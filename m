From: "Mica" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/ar/art/package.nix
Date: Sat, 31 May 2025 16:17:08 +0000
Message-ID: <412709.patch.d5a24c8ead3f@nixpkgs.nixlore.dev>
In-Reply-To: <412709@nixpkgs.nixlore.dev>
References: <412709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412709/commits/d5a24c8ead3f4a981fd4131731a490e39de5420b
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/ar/art/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 11f74632f651..6854015e9d81 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -44,8 +44,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "artpixls";
-    repo = "art";
-    rev = version;
+    repo = "ART";
+    tag = version;
     hash = "sha256-lKjYSKjZSJ9HtbmGWFR0bVv6hLnRzpklq2ueWirJ+Nw=";
   };
 
