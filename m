From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:41 +0000
Message-ID: <288975.patch.82a96f43da33@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/82a96f43da336b183b01812de294f8a1d5b7ba52
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ophcrack/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/ophcrack/default.nix b/pkgs/tools/security/ophcrack/default.nix
index 16d18066d18b..83be3da22317 100644
--- a/pkgs/tools/security/ophcrack/default.nix
+++ b/pkgs/tools/security/ophcrack/default.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
   };
 
  buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat qtcharts ];
- 
  nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook ];
 
  configPhase = ''
