From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] appflowy: 0.7.3 -> 0.7.4
Date: Sat, 26 Oct 2024 19:18:45 +0000
Message-ID: <351509.patch.b67cb9c5fe54@nixpkgs.nixlore.dev>
In-Reply-To: <351509@nixpkgs.nixlore.dev>
References: <351509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351509/commits/b67cb9c5fe549c06e830cde8742847d5d664c3cc
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.7.4
---
 pkgs/by-name/ap/appflowy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index a1f8fe6e239d..c297c49dc49c 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -17,11 +17,11 @@ let
     rec {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-X+y8TcRXbNtKpCFiOX9iPzJnsCZbXYB3tNdiyQE00Ek=";
+        hash = "sha256-+8uHp4YkW/G2C618QPcd28zidvY3cLJuhZoSyIHRlDE=";
       };
       x86_64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-B3CCYWWJoOVFFvjpeYjRqx9i+36+ZR7swyCjitkU3bg=";
+        hash = "sha256-E4H6wLvb8ezxJaGxt9njvEjNY4jAJIx5agwVjqnTH1Y=";
       };
       aarch64-darwin = x86_64-darwin;
     }
@@ -30,7 +30,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.7.3";
+  version = "0.7.4";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";
