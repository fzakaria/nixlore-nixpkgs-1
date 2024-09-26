From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: 4.38.10 -> 4.38.12
Date: Thu, 26 Sep 2024 21:06:39 +0000
Message-ID: <344733.patch.779f5ec48928@nixpkgs.nixlore.dev>
In-Reply-To: <344733@nixpkgs.nixlore.dev>
References: <344733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344733/commits/779f5ec489284e06bb54045fe8ddb43b97c57bce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/authelia/sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/authelia/sources.nix b/pkgs/servers/authelia/sources.nix
index ac5d8eafaf6c..e73c5f6c2def 100644
--- a/pkgs/servers/authelia/sources.nix
+++ b/pkgs/servers/authelia/sources.nix
@@ -1,14 +1,14 @@
 { fetchFromGitHub }:
 rec {
   pname = "authelia";
-  version = "4.38.10";
+  version = "4.38.12";
 
   src = fetchFromGitHub {
     owner = "authelia";
     repo = "authelia";
     rev = "v${version}";
-    hash = "sha256-ugLOhFYpdio1XG0OXCWHY78wfRJOIDizY1Mvd4vfp18=";
+    hash = "sha256-lMAKvqKoNvMXvVD+diByiUz3a/PiO8n0BBsQLQfSa90=";
   };
-  vendorHash = "sha256-0PkS+mqDPnb4OixWttIIUqX74qzW63OZP+DMMbuClHg=";
-  pnpmDepsHash = "sha256-K+9yeQGXhqbOS/zwPphYElAEmeYkQ6A9JKgkcaxHAw4=";
+  vendorHash = "sha256-Q7jWeMVBKU/maSk3EACTYOaacQz39M5wZ0CAvKus7p8=";
+  pnpmDepsHash = "sha256-lSh+RF/Svr8BxnuMAA3ZLSu/MOipQiVEynM1901uGNM=";
 }
