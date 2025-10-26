module "gke_cluster" {
  source             = "../../modules/gcp-k8s"
  project_id         = var.project_id
  name               = "my-gke-cluster"
  location           = "us-central1"
  node_locations     = ["us-central1-a", "us-central1-b"]
  initial_node_count = 1
  machine_type       = "e2-medium"
  
}
