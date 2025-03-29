From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallery-dl: 1.29.2 -> 1.29.3
Date: Sat, 29 Mar 2025 12:31:10 +0000
Message-ID: <394304.patch.58d5acd40093@nixpkgs.nixlore.dev>
In-Reply-To: <394304@nixpkgs.nixlore.dev>
References: <394304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394304/commits/58d5acd400931eebf264d0eda8a3d5d262e53a70
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mikf/gallery-dl/releases/tag/v1.29.3
Diff: mikf/gallery-dl@v1.29.2...v1.29.3
---
 pkgs/by-name/ga/gallery-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index 1f976936aa8c..cded6b78595c 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "gallery-dl";
-  version = "1.29.2";
+  version = "1.29.3";
 in
 python3Packages.buildPythonApplication {
   inherit pname version;
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication {
     owner = "mikf";
     repo = "gallery-dl";
     tag = "v${version}";
-    hash = "sha256-vr+qvztNtFMnDzi0GGX10eZCj5EqXj03OnIXudvrumU=";
+    hash = "sha256-LzMiJxMl6IWtUloWxBAMLvkhnTQpHkz/gjWl5gW2sZ0=";
   };
 
   build-system = [ python3Packages.setuptools ];
