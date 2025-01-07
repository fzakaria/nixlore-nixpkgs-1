From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing-relay: 1.28.1 -> 1.29.0
Date: Tue, 07 Jan 2025 00:33:24 +0000
Message-ID: <371616.patch.448e9b84a9d1@nixpkgs.nixlore.dev>
In-Reply-To: <371616@nixpkgs.nixlore.dev>
References: <371616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371616/commits/448e9b84a9d15fc0ce5119c5c4c2eaf1e397cf7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 06208da05641..ee81b1df3677 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -13,16 +13,16 @@ let
   common = { stname, target, postInstall ? "" }:
     buildGoModule rec {
       pname = stname;
-      version = "1.28.1";
+      version = "1.29.0";
 
       src = fetchFromGitHub {
         owner = "syncthing";
         repo = "syncthing";
         tag = "v${version}";
-        hash = "sha256-Xr2765+DDK7dm3WDIwB3vbMG5CrguxsFp9qGd4wwhnA=";
+        hash = "sha256-wBYyyyvJNj4epDItCGvHIJy7wl9BRsoG5oUrpGcpHXA=";
       };
 
-      vendorHash = "sha256-V8mMvIiEaYzTIFwUsdcV5ntHklR7Cs3ZhB5nYUT0180=";
+      vendorHash = "sha256-OswyGEq8PkpLYCnnnCsaPYA/Yly13Lm5T6gh4oWBKtI=";
 
       nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
         # Recent versions of macOS seem to require binaries to be signed when
