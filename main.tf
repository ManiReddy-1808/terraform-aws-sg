resource "aws_security_group" "main" {
  name = "${var.project}-${var.environment}-${var.sg_name}" # roboshop-dev-mongodb
  description = "Allow TLS inbound traffic for ${var.project} in ${var.environment} for component ${var.sg_name}"
  vpc_id = var.vpc_id

  # Allow all outbound traffic by default
  egress { 
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = merge(
    var.sg_tags, # 1st this bcz ? User defined tags from variable
    local.common_tags,
    {
        Name = "${var.project}-${var.environment}-${var.sg_name}" 
        # We are over-ridding "Name tag" if user has passed in sg_tags variable
    },
  )
}