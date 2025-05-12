From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iana-etc: 20250108 -> 20250505
Date: Mon, 12 May 2025 17:58:57 +0000
Message-ID: <406524.patch.d24875eaaf98@nixpkgs.nixlore.dev>
In-Reply-To: <406524@nixpkgs.nixlore.dev>
References: <406524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406524/commits/d24875eaaf98d32d664415d036c3a833681f743d
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Mic92/iana-etc/compare/20250108...20250505

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/ia/iana-etc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ia/iana-etc/package.nix b/pkgs/by-name/ia/iana-etc/package.nix
index f3a2fac0fb3c..62922b2bcc0b 100644
--- a/pkgs/by-name/ia/iana-etc/package.nix
+++ b/pkgs/by-name/ia/iana-etc/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "iana-etc";
-  version = "20250108";
+  version = "20250505";
 
   src = fetchzip {
     url = "https://github.com/Mic92/iana-etc/releases/download/${version}/iana-etc-${version}.tar.gz";
-    sha256 = "sha256-vQxZ8wqAQfBuyQ6QOQonmotBpl0JFJKqkw9NTma1G6k=";
+    sha256 = "sha256-hsmXaMilyDG+JlDvvT8qfgcgk4dVBLil8j4cJzxdkak=";
   };
 
   installPhase = ''
