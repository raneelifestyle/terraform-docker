terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}


resource "docker_image" "web" {
  name         = "ranee47/docker-web-app:latest"
  keep_locally = true
}

resource "docker_container" "web" {
  name  = "terraform-web"
  image = docker_image.web.image_id
  ports {
    internal = 80
    external = 8085
  }
}

output "url" {
  value = "http://localhost:8085"
}