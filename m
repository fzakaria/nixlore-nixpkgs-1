From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jimtcl: mark broken on darwin
Date: Wed, 07 May 2025 15:16:50 +0000
Message-ID: <404950.patch.3dfce27e0bfc@nixpkgs.nixlore.dev>
In-Reply-To: <404950@nixpkgs.nixlore.dev>
References: <404950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404950/commits/3dfce27e0bfcc467d8af3e5fd4547e6b6780f837
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jimtcl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ji/jimtcl/package.nix b/pkgs/by-name/ji/jimtcl/package.nix
index 13181a2c0e5c..908a550d29c1 100644
--- a/pkgs/by-name/ji/jimtcl/package.nix
+++ b/pkgs/by-name/ji/jimtcl/package.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://jim.tcl.tk/";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       dbohdan
       fgaz
