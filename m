From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:33 +0000
Message-ID: <288975.patch.6e194b2a2031@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/6e194b2a2031d45ac49c52c699ebd4f8955c135c
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophcrack/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
index 65406681e132..32c5f5c9e31e 100644
--- a/pkgs/by-name/op/ophcrack/package.nix
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -12,7 +12,6 @@
 , makeWrapper
 , pkg-config
 , expat
-, wrapQtAppsHook
 , cmake
 }:
 
@@ -28,7 +27,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-94zEr7aBeqMjy5Ma50W3qv1S5yx090bYuTieoZaXFcc=";
   };
 
- nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook ];
+ nativeBuildInputs = [ autoreconfHook libtool ];
 
  buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat ];
 
