resource "google_container_cluster" "primary" {
  project  = var.project_id
  name     = var.name
  location = var.location

  remove_default_node_pool = true
  initial_node_count       = 1

  network    = "default"
  subnetwork = "default"

  node_locations = var.node_locations
  deletion_protection = false
}

resource "google_container_node_pool" "primary_nodes" {
  project    = var.project_id
  name       = "${var.name}-node-pool"
  location   = var.location
  cluster    = google_container_cluster.primary.name
  node_count = var.initial_node_count

  node_config {
    machine_type = var.machine_type
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }
}
