From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox: fix psycopg dependency
Date: Tue, 24 Oct 2023 15:42:27 +0000
Message-ID: <263168.patch.e293b32aac8b@nixpkgs.nixlore.dev>
In-Reply-To: <263168@nixpkgs.nixlore.dev>
References: <263168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263168/commits/e293b32aac8b94a23425ba89f473657b1a5bad33
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

netbox requires psycopg version 3, this version is packaged as psycopg.
---
 pkgs/servers/web-apps/netbox/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/netbox/generic.nix b/pkgs/servers/web-apps/netbox/generic.nix
index afd02d798535..a3016d28e8a6 100644
--- a/pkgs/servers/web-apps/netbox/generic.nix
+++ b/pkgs/servers/web-apps/netbox/generic.nix
@@ -57,7 +57,7 @@
         markdown-include
         netaddr
         pillow
-        psycopg2
+        psycopg
         pyyaml
         sentry-sdk
         social-auth-core
