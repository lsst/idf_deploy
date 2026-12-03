variable "application_name" {
  description = "The name of application where GCP resources relate"
  type        = string
}

variable "environment" {
  description = "The environment the single project belongs to"
  type        = string
}

variable "project_id" {
  description = "The ID of the project in which resources will be provisioned."
  type        = string
}

variable "network" {
  description = "Name of the VPC"
  type        = string
  default     = "custom-vpc"
}

variable "butler_service_account" {
  description = "Service account used for Butler GCS access"
  type        = string
  default     = "butler-gcs-butler-gcs-data-sa@data-curation-prod-fbdb.iam.gserviceaccount.com"
}

variable "maximum_cutouts_age" {
  description = "Age of objects in days before deletion from the temporary cutouts bucket"
  type        = number
  default     = 30
}

// Butler Registry DP02 Database variables

variable "butler_registry_dp02_enable" {
  type        = bool
  description = "Conditionally enable Butler Registry DPO02"
  default     = true
}

variable "butler_registry_dp02_db_name" {
  description = "The name of the SQL Database instance"
  default     = "butler-registry-dp02"
}

variable "butler_registry_dp02_database_version" {
  description = "The database version to use for the Butler registry"
  type        = string
  default     = "POSTGRES_16"
}

variable "butler_registry_dp02_tier" {
  description = "The tier for the master instance."
  type        = string
  default     = "db-f1-micro"
}

variable "butler_registry_dp02_database_flags" {
  description = "List of Cloud SQL flags that are applied to the database server. See [more details](https://cloud.google.com/sql/docs/mysql/flags)"
  type = list(object({
    name  = string
    value = string
  }))
  default = [
    { name = "max_connections", value = "400" },
    { name = "password_encryption", value = "scram-sha-256" }
  ]
}

variable "butler_registry_dp02_disk_size" {
  description = "The disk size for the instance in GB.  This value is ignored after initial provisioning with a terraform lifecycle policy in Google module.  This is needed because of auto storage increase is enabled."
  type        = number
  default     = 700
}

variable "butler_registry_dp02_disk_type" {
  description = "The disk type for the instance."
  type        = string
  default     = "PD_SSD"
}

variable "butler_registry_dp02_edition" {
  description = "The edition of the Cloud SQL instance, can be ENTERPRISE or ENTERPRISE_PLUS."
  type        = string
  default     = "ENTERPRISE"
}


variable "butler_registry_dp02_require_ssl" {
  description = "True if the instance should require SSL/TLS for users connecting over IP. Note: SSL/TLS is needed to provide security when you connect to Cloud SQL using IP addresses. If you are connecting to your instance only by using the Cloud SQL Proxy or the Java Socket Library, you do not need to configure your instance to use SSL/TLS."
  type        = bool
  default     = false
}

variable "butler_registry_dp02_ipv4_enabled" {
  type        = bool
  description = "True if enabling public IP on database"
  default     = false
}

variable "butler_registry_dp02_ssl_mode" {
  description = "Specify how SSL connection should be enforced in DB connections.  Options are ALLOW_UNENCRYPTED_AND_ENCRYPTED, ENCRYPTED_ONLY, and TRUSTED_CLIENT_CERTIFICATE_REQUIRED"
  type        = string
  default     = "ALLOW_UNENCRYPTED_AND_ENCRYPTED"
}

variable "butler_registry_dp02_database_tier" {
  description = "The tier for general database"
  type        = string
  default     = "db-g1-small"
}

variable "butler_registry_dp02_db_maintenance_window_day" {
  type        = number
  description = "The day of week (1-7) for the instance maintenance."
  default     = 1
}

variable "butler_registry_dp02_db_maintenance_window_hour" {
  type        = number
  description = "The hour of day (0-23) maintenance window for the instance maintenance."
  default     = 23
}

variable "butler_registry_dp02_db_maintenance_window_update_track" {
  type        = string
  description = "The update track of maintenance window for the instance maintenance. Can be either `canary` or `stable`."
  default     = "stable"
}

variable "butler_registry_dp02_backups_enabled" {
  type        = bool
  description = "True if backup configuration is enabled"
  default     = false
}

variable "butler_registry_dp02_backups_start_time" {
  type        = string
  description = "Start time for backups"
  default     = "09:00"
}

variable "butler_registry_dp02_backups_point_in_time_recovery_enabled" {
  type        = bool
  description = "Enable Point in Time Recovery for backups"
  default     = true
}

variable "enable_legacy_butler_registry" {
  type        = bool
  description = "Enable Butler registry DB that was previously used for DP0.2"
  default     = true
}

variable "butler_registry_dp1_enabled" {
  type        = bool
  description = "Conditionally enable Butler Registry DPO02"
  default     = false
}

variable "butler_registry_dp1_tier" {
  description = "The tier for the master instance."
  type        = string
  default     = "db-custom-2-7680"
}

variable "butler_registry_dp1_backups_enabled" {
  type        = bool
  description = "True if backup configuration is enabled"
  default     = false
}

variable "butler_registry_alloydb_enabled" {
  type        = bool
  description = "True if an AlloyDB cluster will be created to use as the Butler Registry for data previews"
  default     = false
}

variable "butler_prompt_data_products_enabled" {
  type        = bool
  description = "True if an AlloyDB cluster will be created to use as the Butler Registry for prompt data products."
  default     = false
}

// Science Platform Database variables

variable "science_platform_database_version" {
  description = "The database version to use for the Science Platform"
  type        = string
  default     = "POSTGRES_18"
}

variable "science_platform_database_tier" {
  description = "The tier for general database"
  type        = string
  default     = "db-g1-small"
}

variable "science_platform_db_maintenance_window_day" {
  type        = number
  description = "The day of week (1-7) for the instance maintenance."
  default     = 1
}

variable "science_platform_db_maintenance_window_hour" {
  type        = number
  description = "The hour of day (0-23) maintenance window for the instance maintenance."
  default     = 23
}

variable "science_platform_db_maintenance_window_update_track" {
  type        = string
  description = "The update track of maintenance window for the instance maintenance. Can be either `canary` or `stable`."
  default     = "stable"
}

variable "science_platform_backups_enabled" {
  type        = bool
  description = "True if backup configuration is enabled"
  default     = false
}

variable "science_platform_backups_start_time" {
  type        = string
  description = "Start time for backups"
  default     = "09:00"
}

variable "science_platform_database_flags" {
  description = "List of Cloud SQL flags that are applied to the database server. See [more details](https://cloud.google.com/sql/docs/mysql/flags)"
  type = list(object({
    name  = string
    value = string
  }))
  default = [
    { name = "cloudsql.iam_authentication", value = "on" },
    { name = "max_connections", value = "500" },
    { name = "password_encryption", value = "scram-sha-256" }
  ]
}

variable "science_platform_insights_config" {
  description = "Query Insights configuration. Set this to null to disable Query Insights. Valid values are described in the `insights_config` value here: https://registry.terraform.io/modules/GoogleCloudPlatform/sql-db/google/latest/submodules/postgresql"
  type = object({
    enhanced_query_insights_enabled = optional(bool, false)
    query_plans_per_minute          = optional(number, 5)
    query_string_length             = optional(number, 1024)
    record_application_tags         = optional(bool, false)
    record_client_address           = optional(bool, false)
  })
  default = null
}

variable "tap_uploads_enabled" {
  type        = bool
  description = "Create the tap_uploads BigQuery dataset and GCS bucket for TAP table uploads"
  default     = false
}

variable "tap_uploads_max_age" {
  type        = number
  description = "Age of objects in days before deletion from the TAP uploads bucket"
  default     = 2
}

variable "tap_uploads_table_expiration_ms" {
  type        = number
  description = "Default expiration for tables in the tap_uploads dataset, in milliseconds"
  default     = 86400000
}

variable "bigquery_bi_engine_reservation_gb" {
  type        = number
  description = "Size in GiB of the BI Engine reservation in the US location for BigQuery TAP jobs, or 0 for no reservation"
  default     = 0
}

variable "tap_results_max_age" {
  type        = number
  description = "Age of objects in days before deletion from the TAP results bucket (7 days by default)."
  default     = 7
}
