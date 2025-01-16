From: "Leon Riesebos" <28567817+lriesebos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfortivpn-webview: 1.2.0 -> 1.2.3
Date: Thu, 16 Jan 2025 22:25:44 +0000
Message-ID: <374391.patch.5cf8e529e8be@nixpkgs.nixlore.dev>
In-Reply-To: <374391@nixpkgs.nixlore.dev>
References: <374391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374391/commits/5cf8e529e8be04bfdf297e2ecc11a0f08b1f895e
X-GitHub-Login: lriesebos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Leon Riesebos <28567817+lriesebos@users.noreply.github.com>
---
 pkgs/by-name/op/openfortivpn-webview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openfortivpn-webview/package.nix b/pkgs/by-name/op/openfortivpn-webview/package.nix
index e0887c17d80d..903b03bdf261 100644
--- a/pkgs/by-name/op/openfortivpn-webview/package.nix
+++ b/pkgs/by-name/op/openfortivpn-webview/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "1.2.0";
+  version = "1.2.3";
 in
 buildNpmPackage {
   pname = "openfortivpn-webview";
@@ -16,7 +16,7 @@ buildNpmPackage {
       owner = "gm-vm";
       repo = "openfortivpn-webview";
       rev = "v${version}-electron";
-      hash = "sha256-HheqDjlWxHJS0+OEhRTwANs9dyz3lhhCmWh+YH4itOk=";
+      hash = "sha256-jGDCFdqRfnYwUgVs3KO1pDr52JgkYVRHi2KvABaZFl4=";
     })
     + "/openfortivpn-webview-electron";
 
@@ -27,7 +27,7 @@ buildNpmPackage {
     runHook postInstall
   '';
 
-  npmDepsHash = "sha256-Vf8R0+RXHlXwPOnPENw8ooxIXT3kSppQmB2yk5TWEwg=";
+  npmDepsHash = "sha256-NKGu9jZMc+gd4BV1PnF4ukCNkjdUpZIJlYJ7ZzO+5WI=";
   dontNpmBuild = true;
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
