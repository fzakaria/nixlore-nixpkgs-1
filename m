From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2023-08-27 -> 0.1-unstable-2025-04-05
Date: Wed, 09 Apr 2025 19:40:24 +0000
Message-ID: <397459.patch.d701b6e85d70@nixpkgs.nixlore.dev>
In-Reply-To: <397459@nixpkgs.nixlore.dev>
References: <397459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397459/commits/d701b6e85d709917acb84c2dcb001ba00413bf01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index aa2f4c961389..787a17f71af9 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2023-08-27";
+  version = "0.1-unstable-2025-04-05";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "7b7f2041e346f0d4fff8c834a763edc4f4d88896";
-    hash = "sha256-L52h94uohLMnj29lZj+i9hM8n9hIYo20nRS8RCW8npY=";
+    rev = "cd9fb6c0693b28ea2c18511aa6416637bc5c91f6";
+    hash = "sha256-mdHGK2hru7F66lHQtEMpvys8ZzMQMGyzxvPj625bvn8=";
   };
 
   nativeBuildInputs = [
