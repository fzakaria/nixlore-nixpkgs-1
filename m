From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] sxwm: Removed with lib i had forgotten to remove
Date: Mon, 19 May 2025 12:10:00 +0000
Message-ID: <408696.patch.81c5a3493250@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/81c5a34932503c8031eadd3cbbf45c28c7b6b915
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sxwm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
index 058dcdf4774d..fb61667ce4d0 100644
--- a/pkgs/by-name/sx/sxwm/package.nix
+++ b/pkgs/by-name/sx/sxwm/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/uint23/sxwm";
     changelog = "https://github.com/uint23/sxwm/releases/tag/v${finalAttrs.version}";
     description = "Minimal. Fast. Configurable. Tiling Window Manager for X11";
