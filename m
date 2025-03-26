From: "Ben Lovell" <ben.j.lovell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fixed number of Privacy Extensions RFC 4941
Date: Wed, 26 Mar 2025 14:36:28 +0000
Message-ID: <393402.patch.2f7506af3a45@nixpkgs.nixlore.dev>
In-Reply-To: <393402@nixpkgs.nixlore.dev>
References: <393402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393402/commits/2f7506af3a4507b9d2dc1e028bfa7c700d75b1e9
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous RFC was an extension to the atom format, completely unrelated.
---
 nixos/doc/manual/configuration/ipv6-config.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/ipv6-config.section.md b/nixos/doc/manual/configuration/ipv6-config.section.md
index b4fe0d759b8a..da10265dc2a6 100644
--- a/nixos/doc/manual/configuration/ipv6-config.section.md
+++ b/nixos/doc/manual/configuration/ipv6-config.section.md
@@ -2,7 +2,7 @@
 
 IPv6 is enabled by default. Stateless address autoconfiguration is used
 to automatically assign IPv6 addresses to all interfaces, and Privacy
-Extensions (RFC 4946) are enabled by default. You can adjust the default
+Extensions (RFC 4941) are enabled by default. You can adjust the default
 for this by setting [](#opt-networking.tempAddresses). This option
 may be overridden on a per-interface basis by
 [](#opt-networking.interfaces._name_.tempAddress). You can disable
