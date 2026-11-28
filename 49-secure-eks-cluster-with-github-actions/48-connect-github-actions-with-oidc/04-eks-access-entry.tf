resource "aws_eks_access_entry" "github_actions_eks_access" {
  cluster_name      = local.eks_cluster_name
  principal_arn     = aws_iam_role.github_actions_role.arn
  type              = "STANDARD"
}

resource "aws_eks_access_policy_association" "github_actions_eks_access_policy" {
  cluster_name  = local.eks_cluster_name
  principal_arn = aws_iam_role.github_actions_role.arn

  # authorize kubernetes operations
  policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSEditPolicy"

  access_scope {
    type = "namespace"

    namespaces = [
      "default"
    ]
  }

  depends_on = [
    aws_eks_access_entry.github_actions_eks_access
  ]
}