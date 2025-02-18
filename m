From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] base16-shell-preview: 1.0.0 -> 1.1.0
Date: Tue, 18 Feb 2025 21:12:45 +0000
Message-ID: <383178.patch.f36620496ae3@nixpkgs.nixlore.dev>
In-Reply-To: <383178@nixpkgs.nixlore.dev>
References: <383178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383178/commits/f36620496ae3a76ccd90ce55021a76ea0e753f0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base16-shell-preview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/base16-shell-preview/package.nix b/pkgs/by-name/ba/base16-shell-preview/package.nix
index b949d4dbd49c..dfc760d0e8c2 100644
--- a/pkgs/by-name/ba/base16-shell-preview/package.nix
+++ b/pkgs/by-name/ba/base16-shell-preview/package.nix
@@ -6,7 +6,7 @@
 
 let
   pname = "base16-shell-preview";
-  version = "1.0.0";
+  version = "1.1.0";
 in
 python3Packages.buildPythonApplication {
   inherit pname version;
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication {
   src = fetchPypi {
     inherit version;
     pname = "${lib.replaceStrings [ "-" ] [ "_" ] pname}";
-    hash = "sha256-retnbxjdjo+NeA1B0+jpM9kToAX/Rh0ze0yNF9AfDiU=";
+    hash = "sha256-UWS1weiccSGqBU8grPAUKkuXb7qs5wliHVaPgdW4KtI=";
   };
 
   # If enabled, it will attempt to run '__init__.py, failing by trying to write
