variable "mssql_job_steps" {
  description = <<EOT
Map of mssql_job_steps, attributes below
Required:
    - job_id
    - job_step_index
    - job_target_group_id
    - name
    - sql_script
Optional:
    - initial_retry_interval_seconds
    - job_credential_id
    - maximum_retry_interval_seconds
    - retry_attempts
    - retry_interval_backoff_multiplier
    - timeout_seconds
    - output_target (block):
        - job_credential_id (optional)
        - mssql_database_id (required)
        - schema_name (optional)
        - table_name (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    job_id                            = string
    job_step_index                    = number
    job_target_group_id               = string
    name                              = string
    sql_script                        = string
    initial_retry_interval_seconds    = optional(number)
    job_credential_id                 = optional(string)
    maximum_retry_interval_seconds    = optional(number)
    retry_attempts                    = optional(number)
    retry_interval_backoff_multiplier = optional(number)
    timeout_seconds                   = optional(number)
    output_target = optional(object({
      job_credential_id = optional(string)
      mssql_database_id = string
      schema_name       = optional(string)
      table_name        = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        can(regex("^(/[^/]+/[^/]+)+$", v.job_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.job_credential_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.job_credential_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.job_step_index >= 1
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        can(regex("^(/[^/]+/[^/]+)+$", v.job_target_group_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        length(v.sql_script) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.initial_retry_interval_seconds == null || (v.initial_retry_interval_seconds >= 1 && v.initial_retry_interval_seconds <= 2147483)
      )
    ])
    error_message = "must be between 1 and 2147483"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.maximum_retry_interval_seconds == null || (v.maximum_retry_interval_seconds >= 1 && v.maximum_retry_interval_seconds <= 2147483)
      )
    ])
    error_message = "must be between 1 and 2147483"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.output_target == null || (can(regex("^(/[^/]+/[^/]+)+$", v.output_target.mssql_database_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.output_target == null || (length(v.output_target.table_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.output_target == null || (v.output_target.job_credential_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.output_target.job_credential_id))))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.output_target == null || (v.output_target.schema_name == null || (length(v.output_target.schema_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.retry_attempts == null || (v.retry_attempts >= 1 && v.retry_attempts <= 2147483647)
      )
    ])
    error_message = "must be between 1 and 2147483647"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.retry_interval_backoff_multiplier == null || (v.retry_interval_backoff_multiplier >= 1)
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_steps : (
        v.timeout_seconds == null || (v.timeout_seconds >= 1 && v.timeout_seconds <= 2147483)
      )
    ])
    error_message = "must be between 1 and 2147483"
  }
}

