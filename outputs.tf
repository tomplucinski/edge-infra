output "edge_public_ip" {
  value = aws_instance.edge.public_ip
}

output "ssh_command" {
  value = "ssh ubuntu@${aws_instance.edge.public_ip}"
}

output "argocd_url" {
  value = "http://${aws_instance.edge.public_ip}:30080"
}

output "argocd_initial_password_command" {
  value = "ssh ubuntu@${aws_instance.edge.public_ip} 'sudo kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath=\"{.data.password}\" | base64 -d; echo'"
}