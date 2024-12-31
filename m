From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsdbq: 2.6.7 -> 2.6.8
Date: Tue, 31 Dec 2024 01:18:25 +0000
Message-ID: <369541.patch.70aeff5814a0@nixpkgs.nixlore.dev>
In-Reply-To: <369541@nixpkgs.nixlore.dev>
References: <369541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369541/commits/70aeff5814a04f7a1a7eec659525cd129f9ada57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsdbq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnsdbq/package.nix b/pkgs/by-name/dn/dnsdbq/package.nix
index fed65506ec3d..9070dd89767e 100644
--- a/pkgs/by-name/dn/dnsdbq/package.nix
+++ b/pkgs/by-name/dn/dnsdbq/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "dnsdbq";
-  version = "2.6.7";
+  version = "2.6.8";
 
   src = fetchFromGitHub {
     owner = "dnsdb";
     repo = "dnsdbq";
     rev = "v${version}";
-    hash = "sha256-VeoLgDLly5bDIzvcf6Xb+tqCaQxIzeSpoW3ij+Hq4O8=";
+    hash = "sha256-5Pi8xFZXnU3abIsH9m6xqrQ6NnEtAbhMU6HXsOYP0gg=";
   };
 
   passthru = {
