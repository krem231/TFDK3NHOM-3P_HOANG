terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "null_resource" "clone_web" {
  provisioner "local-exec" {
    command = "git clone https://github.com/krem231/TFDK3NHOM-3P_HOANG.git ./website_clone || (cd ./website_clone && git pull)"
  }
}

resource "docker_container" "nginx" {
  depends_on = [null_resource.clone_web]
  name  = "CON_NGINX_VAA_MAY_P_HOANG"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8080
    ip       = "0.0.0.0"
  }

  volumes {
    host_path      = abspath("./website_clone/website")
    container_path = "/usr/share/nginx/html"
  }
}