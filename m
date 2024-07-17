From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nova-password: 0.5.6 -> 0.5.7
Date: Wed, 17 Jul 2024 01:40:10 +0000
Message-ID: <327783.patch.82ae6aac2b63@nixpkgs.nixlore.dev>
In-Reply-To: <327783@nixpkgs.nixlore.dev>
References: <327783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327783/commits/82ae6aac2b63038ffd6782f8b82705868ee351e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nova-password/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/nova-password/package.nix b/pkgs/by-name/no/nova-password/package.nix
index a396e0c80dbb..225366dfacfb 100644
--- a/pkgs/by-name/no/nova-password/package.nix
+++ b/pkgs/by-name/no/nova-password/package.nix
@@ -5,17 +5,16 @@
 
 buildGoModule rec {
   pname = "nova-password";
-  version = "0.5.6";
+  version = "0.5.7";
 
   src = fetchFromGitHub {
     owner = "sapcc";
     repo = "nova-password";
     rev = "refs/tags/v${version}";
-    hash = "sha256-pBew5c+wlXwMLDjgwwdOSUyTxPGpa9AwbhZni8FfTsQ=";
+    hash = "sha256-tjjP+LmYaqpzmTk3tgFqZlG1KEeAkfI7RxzSm97jWVU=";
   };
 
-  # The repo contains vendored dependencies
-  vendorHash = null;
+  vendorHash = "sha256-MwemuOaXGl0eF+lVtMCgbBeJGILmaeEHcbu+xp8Lm70=";
 
   meta = {
     description = "Decrypt the admin password generated for the VM in OpenStack";
