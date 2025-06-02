From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: remove discouraged use of finalAttrs.pname
Date: Mon, 02 Jun 2025 17:44:52 +0000
Message-ID: <413307.patch.217a039660ce@nixpkgs.nixlore.dev>
In-Reply-To: <413307@nixpkgs.nixlore.dev>
References: <413307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413307/commits/217a039660ceb98214245211ba9c5ffb9ada291b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 15dc2765fcc6..84802c0ade25 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags =
     [
       "CXXFLAGS=-Wno-elaborated-enum-base"
-      "--docdir=share/doc/${finalAttrs.pname}-${finalAttrs.version}"
+      "--docdir=share/doc/cmake-${finalAttrs.version}"
     ]
     ++ (
       if useSharedLibraries then
