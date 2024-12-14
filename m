From: "Ngoc Nguyen" <ngoc@kotozna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maccy: 0.31.0 -> 2.3.0
Date: Sat, 14 Dec 2024 17:21:11 +0000
Message-ID: <365215.patch.7d16d84fbc59@nixpkgs.nixlore.dev>
In-Reply-To: <365215@nixpkgs.nixlore.dev>
References: <365215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365215/commits/7d16d84fbc59ca385702bb7b416c20b0e9e974f4
X-GitHub-Login: baongoc124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maccy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maccy/package.nix b/pkgs/by-name/ma/maccy/package.nix
index feee61c5220a..f651c2f9d4ce 100644
--- a/pkgs/by-name/ma/maccy/package.nix
+++ b/pkgs/by-name/ma/maccy/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maccy";
-  version = "0.31.0";
+  version = "2.3.0";
 
   src = fetchurl {
     url = "https://github.com/p0deje/Maccy/releases/download/${finalAttrs.version}/Maccy.app.zip";
-    hash = "sha256-vjfFtlX0b3howUc2bTR/pqXwnzjXpK6qPR8+81sANTs=";
+    hash = "sha256-Prr0t3OvPWUnUQ3cTE3D+jj1ASKKmDvGZInKlT1WsJ0=";
   };
 
   dontUnpack = true;
