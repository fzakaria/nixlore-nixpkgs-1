From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] libsForQt5.kitinerary: mark broken
Date: Fri, 09 May 2025 16:40:52 +0000
Message-ID: <405646.patch.772cf181e1f1@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646/commits/772cf181e1f158543a6afb1d62b744babd27c6de
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not worth salvaging.
---
 pkgs/applications/kde/kitinerary.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/kde/kitinerary.nix b/pkgs/applications/kde/kitinerary.nix
index 0ccc338badb1..d0376e1030f3 100644
--- a/pkgs/applications/kde/kitinerary.nix
+++ b/pkgs/applications/kde/kitinerary.nix
@@ -18,6 +18,7 @@ mkDerivation {
   meta = {
     license = with lib.licenses; [ lgpl21 ];
     maintainers = [ lib.maintainers.bkchr ];
+    broken = true; # doesn't build with latest Poppler
   };
   nativeBuildInputs = [
     extra-cmake-modules
