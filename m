From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termpaint: 0.3.0 -> 0.3.1
Date: Wed, 02 Apr 2025 02:14:26 +0000
Message-ID: <395355.patch.418d09c0859c@nixpkgs.nixlore.dev>
In-Reply-To: <395355@nixpkgs.nixlore.dev>
References: <395355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395355/commits/418d09c0859ce2002190b800571748fb12dec21b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termpaint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/termpaint/package.nix b/pkgs/by-name/te/termpaint/package.nix
index 217d27955192..e4fe01bb4a19 100644
--- a/pkgs/by-name/te/termpaint/package.nix
+++ b/pkgs/by-name/te/termpaint/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (final: {
   name = "termpaint";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "termpaint";
     repo = "termpaint";
     rev = final.version;
-    hash = "sha256-AsbUJjz51pedmemI0racMgWRzpbIeNJrK/walFUniR4=";
+    hash = "sha256-7mfGTC5vJ4806bDbrPMSVthtW05a+M3vgUlHGbtaI4Q=";
   };
 
   patches = [ ./0001-meson.build-use-prefix.patch ];
