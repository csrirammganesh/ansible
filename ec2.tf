resource "aws_key_pair" "my_key" {
         key_name = "sriram-ki-key"
         public_key = file("sriram-ki-key.pub")


  
}

resource "aws_default_vpc" "my_vpc" {
         
  
}

resource "aws_security_group" "my_group" {
     vpc_id = aws_default_vpc.my_vpc.id
     name = "sriram-sg"


     ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
     }

     ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
     }

     egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
     }

   tags = {
     Name = "sriram-sg"
   }


  
}

resource "aws_instance" "my_instance" {

          for_each = tomap({
          "sriram-ganesh-master" = "ami-019715e0d74f695be"
          "ganesh-sriram" = "ami-0ffef61f6dc37ae89"
          "munni-chinni" = "ami-019715e0d74f695be"
         })
         key_name = aws_key_pair.my_key.key_name
         security_groups = [aws_security_group.my_group.name]
         ami = each.value
         instance_type = "t2.micro"

        
        root_block_device {
          volume_size = 10
          volume_type = "gp3"
        }

        tags = {
          Name = each.key
        }
}