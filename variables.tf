variable "ami_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
    description = "this is ami used for creating ec2 instance"
}

variable "instance_type" {
    type = string
    # default = "t3.micro"
    description = " instance type used for creating ec2 instance"
    validation {
        condition = contains (["t3.micro","t3.medium","t3.small"], var.instance_type)
        error_message = "please select either t3 micro or medium or small"
    }
}

variable "sg_ids" {
    type = list(string)
}

#optional
variable "tags" {
    type = map
    default = {}
}