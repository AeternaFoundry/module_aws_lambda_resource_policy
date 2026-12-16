output "lambda_resource_policies_policy" {
  description = "Map of policy values across all lambda_resource_policies, keyed the same as var.lambda_resource_policies except keys with no policy are omitted"
  value       = { for k, v in aws_lambda_resource_policy.lambda_resource_policies : k => v.policy if v.policy != null && length(v.policy) > 0 }
}
output "lambda_resource_policies_region" {
  description = "Map of region values across all lambda_resource_policies, keyed the same as var.lambda_resource_policies except keys with no region are omitted"
  value       = { for k, v in aws_lambda_resource_policy.lambda_resource_policies : k => v.region if v.region != null && length(v.region) > 0 }
}
output "lambda_resource_policies_resource_arn" {
  description = "Map of resource_arn values across all lambda_resource_policies, keyed the same as var.lambda_resource_policies except keys with no resource_arn are omitted"
  value       = { for k, v in aws_lambda_resource_policy.lambda_resource_policies : k => v.resource_arn if v.resource_arn != null && length(v.resource_arn) > 0 }
}
output "lambda_resource_policies_revision_id" {
  description = "Map of revision_id values across all lambda_resource_policies, keyed the same as var.lambda_resource_policies except keys with no revision_id are omitted"
  value       = { for k, v in aws_lambda_resource_policy.lambda_resource_policies : k => v.revision_id if v.revision_id != null && length(v.revision_id) > 0 }
}

