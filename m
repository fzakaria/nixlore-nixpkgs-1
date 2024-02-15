From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:40 +0000
Message-ID: <288975.patch.135f9a0f48d2@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/135f9a0f48d21a28441620b08244e3ee7bbda832
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ophcrack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ophcrack/default.nix b/pkgs/tools/security/ophcrack/default.nix
index 89ca4df3e8d4..16d18066d18b 100644
--- a/pkgs/tools/security/ophcrack/default.nix
+++ b/pkgs/tools/security/ophcrack/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
  buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat qtcharts ];
  
- nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook];
+ nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook ];
 
  configPhase = ''
    CFLAGS="-I/usr/include/libxml2/libxml"
