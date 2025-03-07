From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.io: 0-unstable-2025-02-20 -> 0-unstable-2025-03-07
Date: Fri, 07 Mar 2025 11:05:59 +0000
Message-ID: <387873.patch.b52797b4d9da@nixpkgs.nixlore.dev>
In-Reply-To: <387873@nixpkgs.nixlore.dev>
References: <387873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387873/commits/b52797b4d9dacf32b2ea2cdfa967af866aeee8bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/buildAstalModule.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/buildAstalModule.nix b/pkgs/development/libraries/astal/buildAstalModule.nix
index aa15f1526724..1074dc4d484e 100644
--- a/pkgs/development/libraries/astal/buildAstalModule.nix
+++ b/pkgs/development/libraries/astal/buildAstalModule.nix
@@ -39,7 +39,7 @@ let
       cleanArgs args
       // {
         pname = "astal-${name}";
-        version = "0-unstable-2025-02-20";
+        version = "0-unstable-2025-03-07";
 
         __structuredAttrs = true;
         strictDeps = true;
@@ -47,8 +47,8 @@ let
         src = fetchFromGitHub {
           owner = "Aylur";
           repo = "astal";
-          rev = "3620d51bc6c23ada1bd4b7c9cf1c458c138e68df";
-          hash = "sha256-h6RFLln99Br7o0TmtKE+vd6F2PQiGBIrRobf4Ld2wRA=";
+          rev = "e14e19c220575446c4a0e815705c88b28e3850e0";
+          hash = "sha256-SJ/m4Go4tSj8BnKLGwnLT6yN2pdlewepuXPmaDrzuK4=";
         };
 
         sourceRoot = "${finalAttrs.src.name}/${sourceRoot}";
