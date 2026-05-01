resource "google_storage_bucket" "static_web_bucket61" {
  name          = "static_web_bucket61"
  location      = "us-central1"
  force_destroy = true
  

  uniform_bucket_level_access = true

  website {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }
}

resource "google_storage_bucket_iam_binding" "static_web_bucket61_public" {
  bucket = google_storage_bucket.static_web_bucket61.name
  role   = "roles/storage.objectViewer"

  members = [
    "allUsers",
  ]
}

resource "google_storage_bucket_object" "object_1" {
  name         = "404.html"
  bucket       = google_storage_bucket.static_web_bucket61.name
  source       = "./scr/404.html"
  content_type = "text/html"
}

resource "google_storage_bucket_object" "object_2" {
  name         = "index.html"
  bucket       = google_storage_bucket.static_web_bucket61.name
  source       = "./scr/index.html"
  content_type = "text/html"
}

resource "google_storage_bucket_object" "object_3" {
  name         = "style.css"
  bucket       = google_storage_bucket.static_web_bucket61.name
  source       = "./scr/style.css"
  content_type = "text/html"
}

resource "google_storage_bucket_object" "image_object_4" {
  name         = "big_unck.png"
  bucket       = google_storage_bucket.static_web_bucket61.name
  source       = "big_unck.png"
  content_type = "image/png"
}

####################
resource "local_file" "big_static_uncle" {
  filename = "favorite_uncle.txt"
  content  = "My favorite Uncle is PIMP."
}

###############
resource "google_compute_network" "big_static_vpc" {
  name                    = "big-static-vpc"
  auto_create_subnetworks = true
}

output "url" {
 value = google_storage_bucket.static_web_bucket61.url

}

output "self_link" {
 value = google_storage_bucket.static_web_bucket61.self_link

}