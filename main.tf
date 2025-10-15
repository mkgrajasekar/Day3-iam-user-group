# Create an IAM group
resource "aws_iam_group" "day3_group" {
  name = "day3_group"
 }


resource "aws_iam_user" "day3-user1" {
  name = "day3-user1"
  
}

resource "aws_iam_user" "day3-user2" {
  name = "day3-user2"
  
}


resource "aws_iam_user_group_membership" "day3_group_membership1" {
  user   =  aws_iam_user.day3-user1.name
  groups = [aws_iam_group.day3_group.name]
}

resource "aws_iam_user_group_membership" "day3_group_membership2" {
  user   =  aws_iam_user.day3-user2.name
  groups = [aws_iam_group.day3_group.name]
}

