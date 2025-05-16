From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libplctag: 2.6.3 -> 2.6.4
Date: Fri, 16 May 2025 10:16:47 +0000
Message-ID: <407579.patch.c5a7c999afff@nixpkgs.nixlore.dev>
In-Reply-To: <407579@nixpkgs.nixlore.dev>
References: <407579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407579/commits/c5a7c999afff10a47bc55a797e4a08182ce76679
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ff91b07530766f253ceba81b7aa8d37640d7fa4)
---
 pkgs/by-name/li/libplctag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libplctag/package.nix b/pkgs/by-name/li/libplctag/package.nix
index b83fb999b2aa..15a07807b564 100644
--- a/pkgs/by-name/li/libplctag/package.nix
+++ b/pkgs/by-name/li/libplctag/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libplctag";
-  version = "2.6.3";
+  version = "2.6.4";
 
   src = fetchFromGitHub {
     owner = "libplctag";
     repo = "libplctag";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HUog7Tlm4jiqYXk22dziumCA/68c35+OwnTNYu9mV5E=";
+    hash = "sha256-pk+N78MITI8G+LHyc6fXhqWeLyCOdUEkPePM2RtpMCE=";
   };
 
   env = {
