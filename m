From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beszel: 0.9.0 -> 0.9.1
Date: Wed, 08 Jan 2025 16:44:15 +0000
Message-ID: <372182.patch.ce764e088771@nixpkgs.nixlore.dev>
In-Reply-To: <372182@nixpkgs.nixlore.dev>
References: <372182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372182/commits/ce764e08877172f90b12f9baea8bdce5cfc4fb1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beszel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
index cd7b74290ad9..0d8906ffa4ff 100644
--- a/pkgs/by-name/be/beszel/package.nix
+++ b/pkgs/by-name/be/beszel/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "beszel";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "henrygd";
     repo = "beszel";
     tag = "v${version}";
-    hash = "sha256-VB3ICoJrBIwP27jZJASQin4xzQ04089VqwFp7hfqZaQ=";
+    hash = "sha256-tZLv/YwamQpZDo2Ha86z3lpDdLl7PVarBiAXJtCn1UE=";
   };
 
   webui = buildNpmPackage {
@@ -54,7 +54,7 @@ buildGoModule rec {
 
   sourceRoot = "${src.name}/beszel";
 
-  vendorHash = "sha256-yvHsmA4FtENIxKNMS8Bm9bC4dbE64XCX5KP9JYkTtKc=";
+  vendorHash = "sha256-h4JgRzjpG17kKXEchX+OtLBnjjd0C3D37jUCvOqQXP0=";
 
   preBuild = ''
     mkdir -p site/dist
