From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upscaler: 1.4.1 -> 1.5.0
Date: Tue, 29 Apr 2025 19:24:32 +0000
Message-ID: <402882.patch.9e86aa64b1f4@nixpkgs.nixlore.dev>
In-Reply-To: <402882@nixpkgs.nixlore.dev>
References: <402882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402882/commits/9e86aa64b1f4b082c24aec3114777f707d01b5cc
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/Upscaler/-/compare/1.4.1...1.5.0
---
 pkgs/by-name/up/upscaler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upscaler/package.nix b/pkgs/by-name/up/upscaler/package.nix
index 8fc336d9b205..6c3c0629ee7c 100644
--- a/pkgs/by-name/up/upscaler/package.nix
+++ b/pkgs/by-name/up/upscaler/package.nix
@@ -18,7 +18,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "upscaler";
-  version = "1.4.1";
+  version = "1.5.0";
 
   pyproject = false; # meson instead of pyproject
 
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
     owner = "World";
     repo = "Upscaler";
     rev = version;
-    hash = "sha256-WjhefFyd1hnngD/uIvgjAI4i6AyoldDJKWocvotGw9g=";
+    hash = "sha256-WXMbnXqFrnPLigRAGZb71U2nqixwaqmgpxyenW1Y0gs=";
   };
 
   passthru.updateScript = gitUpdater { };
