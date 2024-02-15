From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:30 +0000
Message-ID: <288975.patch.f91e094496a3@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/f91e094496a344aef98b4afd390e3873cb2713ad
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophcrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
index c2d3a5ead0ee..cd313a9af638 100644
--- a/pkgs/by-name/op/ophcrack/package.nix
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
  nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook ];
 
- buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat qtcharts qtbase ];
+ buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat qtcharts ];
 
  configPhase = ''
    CFLAGS="-I/usr/include/libxml2/libxml/"
