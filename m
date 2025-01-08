From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pocket-casts: update pinned electron version
Date: Wed, 08 Jan 2025 10:50:09 +0000
Message-ID: <372095.patch.fac97652edb1@nixpkgs.nixlore.dev>
In-Reply-To: <372095@nixpkgs.nixlore.dev>
References: <372095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372095/commits/fac97652edb1d5c8ac7cb8fcfff7bb29079089ed
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 31 will be end-of-life soon, as per [release timeline].

[release timeline]: https://www.electronjs.org/docs/latest/tutorial/electron-timelines
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dee3a22cb9c4..c84f64b149cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2557,7 +2557,7 @@ with pkgs;
   patool = with python3Packages; toPythonApplication patool;
 
   pocket-casts = callPackage ../applications/audio/pocket-casts {
-    electron = electron_31;
+    electron = electron_32;
   };
 
   pueue = darwin.apple_sdk_11_0.callPackage ../applications/misc/pueue {
