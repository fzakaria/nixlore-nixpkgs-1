From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mullvad-browser: 14.5.3 -> 14.5.4
Date: Tue, 24 Jun 2025 21:26:12 +0000
Message-ID: <419694.patch.61551f162e3a@nixpkgs.nixlore.dev>
In-Reply-To: <419694@nixpkgs.nixlore.dev>
References: <419694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419694/commits/61551f162e3abb4f0114164546bba7a1f3c4c71a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mullvad/mullvad-browser/releases/tag/14.5.4
(cherry picked from commit de45b4a4d194281e4378e93a1c184d2825c0713a)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 04856eade365..c58500e33da2 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -97,7 +97,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg ]
   );
 
-  version = "14.5.3";
+  version = "14.5.4";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -109,7 +109,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-W005Lkgw96sYseB8LBE76b7+RxMC5vNb1+3KrDp8IE0=";
+      hash = "sha256-DJEc+2GJHxG49euVpwH8h/yLoR6DVn0a0ZUFS429XaA=";
     };
   };
 
