From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commafeed: 7.6.2 -> 7.7.1
Date: Sat, 12 Dec 2026 12:07:58 +0000
Message-ID: <601298.patch.1dd236df3c2a@nixpkgs.nixlore.dev>
In-Reply-To: <601298@nixpkgs.nixlore.dev>
References: <601298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601298/commits/1dd236df3c2aac5bd5004ff030bb0edb313c20a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commafeed/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
index 48496462bc1e..fe3e988295e3 100644
--- a/pkgs/by-name/co/commafeed/package.nix
+++ b/pkgs/by-name/co/commafeed/package.nix
@@ -13,13 +13,13 @@
   nix-update-script,
 }:
 let
-  version = "7.6.2";
+  version = "7.7.1";
 
   src = fetchFromGitHub {
     owner = "Athou";
     repo = "commafeed";
     tag = version;
-    hash = "sha256-H4VVEGOUWaxAtki0dYYfszfLNUpdy8NMRDxFLYFDlCc=";
+    hash = "sha256-MLJhGH869QJW61XiJols4AZi/obc64pklfzIeG/XC1Y=";
   };
 
   frontend = buildNpmPackage {
@@ -29,7 +29,7 @@ let
 
     sourceRoot = "${src.name}/commafeed-client";
 
-    npmDepsHash = "sha256-Zr9d5VmVL8k3VyonBxEa7a8C2o8G6L+Pu1ZeICAd0vo=";
+    npmDepsHash = "sha256-WpZZwRDzIL6YCs+O/DHBbaBIOH39B1TVaWWOPann7QU=";
 
     nativeBuildInputs = [ biome ];
 
@@ -57,7 +57,7 @@ maven.buildMavenPackage {
 
   pname = "commafeed";
 
-  mvnHash = "sha256-j9OMYq6GPZ/A0XSR4CIGXkkOGIUTCcOrcmnQWdX0CIw=";
+  mvnHash = "sha256-TVB2GmLTvKzbGDkH1kCLkjHKSf1o0jtRNtzfy8GlNNU=";
   mvnJdk = jdk25;
 
   mvnParameters = lib.escapeShellArgs [
