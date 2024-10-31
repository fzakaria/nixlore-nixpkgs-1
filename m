From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httptoolkit-server: 1.19.0 -> 1.19.1
Date: Thu, 31 Oct 2024 04:15:12 +0000
Message-ID: <352532.patch.fff2081225b7@nixpkgs.nixlore.dev>
In-Reply-To: <352532@nixpkgs.nixlore.dev>
References: <352532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352532/commits/fff2081225b7e61f5b61f8bf44081f47fcb922f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httptoolkit-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/httptoolkit-server/package.nix b/pkgs/by-name/ht/httptoolkit-server/package.nix
index 1bc90738b120..0ccfe2ac2355 100644
--- a/pkgs/by-name/ht/httptoolkit-server/package.nix
+++ b/pkgs/by-name/ht/httptoolkit-server/package.nix
@@ -15,13 +15,13 @@ let
   nodejs = nodejs_20;
   buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };
 
-  version = "1.19.0";
+  version = "1.19.1";
 
   src = fetchFromGitHub {
     owner = "httptoolkit";
     repo = "httptoolkit-server";
     rev = "refs/tags/v${version}";
-    hash = "sha256-S4Io4X5Hlvm/5HoKIQ/OTor9jZvMz6me5RyfZ8FwOdM=";
+    hash = "sha256-ZKSEUDYLhgdpXe1MWqdLAjhFILJ3njvanoCLkJAIzDk=";
   };
 
   overridesNodeModules = buildNpmPackage' {
@@ -98,7 +98,7 @@ buildNpmPackage' {
 
   patches = [ ./only-build-for-one-platform.patch ];
 
-  npmDepsHash = "sha256-njSNdpo+CIfS9LTnshawJ7297tFc8ssjUqJcHk8kBZE=";
+  npmDepsHash = "sha256-vN8Lm6Nf23rBAuT/Ht2ZneaDIWfu1h7pnJokkoJVzMw=";
 
   npmFlags = [ "--ignore-scripts" ];
 
