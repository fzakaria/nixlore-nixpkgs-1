From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:42 +0000
Message-ID: <288975.patch.895e7d233a5c@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/895e7d233a5c1b82bedb75b8d45d4d3b88935726
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ophcrack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ophcrack/default.nix b/pkgs/tools/security/ophcrack/default.nix
index 83be3da22317..66fc44cb0214 100644
--- a/pkgs/tools/security/ophcrack/default.nix
+++ b/pkgs/tools/security/ophcrack/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
  buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat qtcharts ];
  nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook ];
-
+ dontWrapQtApps = true;
  configPhase = ''
    CFLAGS="-I/usr/include/libxml2/libxml"
     ./configure
