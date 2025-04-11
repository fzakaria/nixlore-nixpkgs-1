From: "Alexandru Tocar" <at@myquiet.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] creek: move `wayland` to `buildInputs`
Date: Fri, 11 Apr 2025 21:48:01 +0000
Message-ID: <398022.patch.c5aedb4101f7@nixpkgs.nixlore.dev>
In-Reply-To: <398022@nixpkgs.nixlore.dev>
References: <398022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398022/commits/c5aedb4101f7c7013306f66f0a02b2802525f3b8
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/creek/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/creek/package.nix b/pkgs/by-name/cr/creek/package.nix
index c9971a1e6bad..0272a9458197 100644
--- a/pkgs/by-name/cr/creek/package.nix
+++ b/pkgs/by-name/cr/creek/package.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     zig.hook
     pkg-config
-    wayland
     wayland-scanner
   ];
 
   buildInputs = [
     fcft
     pixman
+    wayland
     wayland-protocols
   ];
 
