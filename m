From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-live-app: 1.7.5 -> 1.7.6
Date: Sat, 15 Feb 2025 02:29:33 +0000
Message-ID: <382204.patch.2652ae6964e3@nixpkgs.nixlore.dev>
In-Reply-To: <382204@nixpkgs.nixlore.dev>
References: <382204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382204/commits/2652ae6964e3ebcee190cf0081a457daaf59a544
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simple-live-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simple-live-app/package.nix b/pkgs/by-name/si/simple-live-app/package.nix
index 390c98dc1ce6..6a720e43194d 100644
--- a/pkgs/by-name/si/simple-live-app/package.nix
+++ b/pkgs/by-name/si/simple-live-app/package.nix
@@ -39,13 +39,13 @@
 }:
 flutter324.buildFlutterApplication rec {
   pname = "simple-live-app";
-  version = "1.7.5";
+  version = "1.7.6";
 
   src = fetchFromGitHub {
     owner = "xiaoyaocz";
     repo = "dart_simple_live";
     tag = "v${version}";
-    hash = "sha256-0tEvPKYJnPDLvHv873JaRSuhkeXTTK4whnCuYpUK0yo=";
+    hash = "sha256-nnbGSqPyqoGNOjFx75soy+0liYv6pVwiLBGb7yV1AgI=";
   };
 
   sourceRoot = "${src.name}/simple_live_app";
