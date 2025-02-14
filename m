From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gworkspace: 1.0.0 -> 1.1.0
Date: Fri, 14 Feb 2025 12:42:27 +0000
Message-ID: <382031.patch.00399cdd47b5@nixpkgs.nixlore.dev>
In-Reply-To: <382031@nixpkgs.nixlore.dev>
References: <382031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382031/commits/00399cdd47b58bcb36bddd0fba851fda870df951
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gworkspace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gw/gworkspace/package.nix b/pkgs/by-name/gw/gworkspace/package.nix
index 0f12f00838b6..14ee2c6b694e 100644
--- a/pkgs/by-name/gw/gworkspace/package.nix
+++ b/pkgs/by-name/gw/gworkspace/package.nix
@@ -9,11 +9,11 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "gworkspace";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "ftp://ftp.gnustep.org/pub/gnustep/usr-apps/gworkspace-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-M7dV7RVatw8gdYHQlRi5wNBd6MGT9GqW04R/DoKNu6I=";
+    sha256 = "sha256-zjBOtVgQAILI5EozTzyO5pKglG2BBrwaZqVJCxT/Pzw=";
   };
 
   # additional dependencies:
