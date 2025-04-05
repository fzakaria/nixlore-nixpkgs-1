From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libubox: conform to versioning guidelines
Date: Sat, 05 Apr 2025 19:51:28 +0000
Message-ID: <396418.patch.78a984ae618f@nixpkgs.nixlore.dev>
In-Reply-To: <396418@nixpkgs.nixlore.dev>
References: <396418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396418/commits/78a984ae618fbec797ec590df27bdb87505b77c1
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libubox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libubox/default.nix b/pkgs/development/libraries/libubox/default.nix
index f57e28fb649f..55f1cb1a2c4a 100644
--- a/pkgs/development/libraries/libubox/default.nix
+++ b/pkgs/development/libraries/libubox/default.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "libubox";
-  version = "unstable-2024-12-19";
+  version = "0-unstable-2024-12-19";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/libubox.git";
