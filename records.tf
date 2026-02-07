resource "cloudflare_dns_record" "purelymail_mx" {
  zone_id = var.cloudflare_zone_id
  ttl = 1
  type = "MX"
  name = "@"
  content = "mailserver.purelymail.com"
  comment = "purelymail"
  proxied = false
  priority = 50
}

resource "cloudflare_dns_record" "purelymail_spf" {
  zone_id = var.cloudflare_zone_id
  ttl = 1
  type = "TXT"
  name = "@"
  content = "v=spf1 include:_spf.purelymail.com ~all"
  comment = "purelymail"
  proxied = false
}

resource "cloudflare_dns_record" "purelymail_ownership_proof" {
  zone_id = var.cloudflare_zone_id
  ttl = 1
  type = "TXT"
  name = "@"
  content = "purelymail_ownership_proof=${var.purelymail_ownership_proof}"
  comment = "purelymail"
  proxied = false
}

resource "cloudflare_dns_record" "purelymail_dkim1" {
  zone_id = var.cloudflare_zone_id
  ttl = 1
  type = "CNAME"
  name = "purelymail1._domainkey"
  content = "key1.dkimroot.purelymail.com"
  comment = "purelymail"
  proxied = false
}

resource "cloudflare_dns_record" "purelymail_dkim2" {
  zone_id = var.cloudflare_zone_id
  ttl = 1
  type = "CNAME"
  name = "purelymail2._domainkey"
  content = "key2.dkimroot.purelymail.com"
  comment = "purelymail"
  proxied = false
}

resource "cloudflare_dns_record" "purelymail_dkim3" {
  zone_id = var.cloudflare_zone_id
  ttl = 1
  type = "CNAME"
  name = "purelymail3._domainkey"
  content = "key3.dkimroot.purelymail.com"
  comment = "purelymail"
  proxied = false
}

resource "cloudflare_dns_record" "purelymail_dmarc" {
  zone_id = var.cloudflare_zone_id
  ttl = 1
  type = "CNAME"
  name = "_dmarc"
  content = "dmarcroot.purelymail.com"
  comment = "purelymail"
  proxied = false
}
