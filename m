From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alda: 2.3.1 -> 2.3.2
Date: Thu, 29 May 2025 14:43:08 +0000
Message-ID: <412099.patch.b93e36d2a5e5@nixpkgs.nixlore.dev>
In-Reply-To: <412099@nixpkgs.nixlore.dev>
References: <412099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412099/commits/b93e36d2a5e57ff70ef60ea4abb9137ae4f21812
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alda: update hash
---
 pkgs/by-name/al/alda/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alda/package.nix b/pkgs/by-name/al/alda/package.nix
index d62989bb243e..c497fd4bc6bd 100644
--- a/pkgs/by-name/al/alda/package.nix
+++ b/pkgs/by-name/al/alda/package.nix
@@ -10,12 +10,12 @@
 }:
 let
   pname = "alda";
-  version = "2.3.1";
+  version = "2.3.2";
   src = fetchFromGitHub {
     owner = "alda-lang";
     repo = "alda";
     tag = "release-${version}";
-    hash = "sha256-//VfegK8wkGKSpvtsNTEQqbVJkcucNiamoNIXaEBLb8=";
+    hash = "sha256-qOEYBWU9xL62MyLSsJ0wtNea2eRhd/3ZT27j3gmNzQI=";
   };
   license = lib.licenses.epl20;
 
