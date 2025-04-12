From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] keycloak-discord: 0.5.0 -> 0.6.1
Date: Sat, 12 Apr 2025 09:45:12 +0000
Message-ID: <398102.patch.c459a265cac3@nixpkgs.nixlore.dev>
In-Reply-To: <398102@nixpkgs.nixlore.dev>
References: <398102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398102/commits/c459a265cac3ddb39338cef5feb0e6cbc19bef47
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
- https://github.com/wadahiro/keycloak-discord/releases/tag/v0.6.1
- https://github.com/wadahiro/keycloak-discord/releases/tag/v0.6.0
Full changelog: https://github.com/wadahiro/keycloak-discord/compare/v0.6.0...v0.6.1
---
 pkgs/by-name/ke/keycloak/keycloak-discord/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index daa976b7d59d..88b311837d8e 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "keycloak-discord";
-  version = "0.5.0";
+  version = "0.6.1";
 
   src = fetchurl {
     url = "https://github.com/wadahiro/keycloak-discord/releases/download/v${version}/keycloak-discord-${version}.jar";
-    hash = "sha256-radvUu2a6t0lbo5f/ADqy7+I/ONXB7/8pk2d1BtYzQA=";
+    hash = "sha256-rz+YKV8oiYy+iuwrW0F01gOKuRt0w7FOkxMhFCbzNvs=";
   };
 
   dontUnpack = true;
