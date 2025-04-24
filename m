From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: 5.3.1 -> 5.4.0-b1
Date: Thu, 24 Apr 2025 15:13:51 +0000
Message-ID: <401476.patch.3c569a84d01a@nixpkgs.nixlore.dev>
In-Reply-To: <401476@nixpkgs.nixlore.dev>
References: <401476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401476/commits/3c569a84d01a745bc1217743e10ca9c46c8b5ae4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index b9ec1e89bcd1..a6be6e25e6b2 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
-  version = "5.3.1";
+  version = "5.4.0-b1";
 
   src = fetchurl {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ynG5M21YQzGhII19kmJv0y5L3HIoEdf30dZA+nScuYA=";
+    hash = "sha256-7JmiGqmIb0ASUKTX8sR24dVgS7z2g3tSFAfKUfh16Os=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
