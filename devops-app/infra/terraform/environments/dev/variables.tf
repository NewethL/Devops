variable "app_name" {
  description = "Nom de l'application"
  type        = string
  default     = "devops-app"
}

variable "web_port" {
  description = "Port externe du serveur web"
  type        = number
  default     = 8080
}

variable "environment" {
  description = "Environnement (dev, staging, prod)"
  type        = string
  default     = "dev"
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "L environnement doit etre dev, staging ou prod."
  }
}

variable "web_replicas" {
  description = "Nombre de replicas web"
  type        = number
  default     = 2
}

variable "db_password" {
  description = "Mot de passe de la base de données"
  type        = string
  sensitive   = true
}

variable "db_port" {
  description = "Port de la base de données"
  type        = number
  default     = 5432
}
