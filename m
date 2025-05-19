From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] Update pkgs/by-name/sx/sxwm/package.nix
Date: Mon, 19 May 2025 12:09:49 +0000
Message-ID: <408696.patch.efa1899bbe92@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/efa1899bbe926b224ef618f9c767832525368519
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/by-name/sx/sxwm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
index 4eff62d1cd05..bf0de29c641b 100644
--- a/pkgs/by-name/sx/sxwm/package.nix
+++ b/pkgs/by-name/sx/sxwm/package.nix
@@ -7,7 +7,7 @@
   libXcursor,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sxwm";
   version = "1.5";
 
