From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pocket-casts: update pinned electron version
Date: Sat, 11 Jan 2025 17:37:17 +0000
Message-ID: <372992.patch.3369bd79e297@nixpkgs.nixlore.dev>
In-Reply-To: <372992@nixpkgs.nixlore.dev>
References: <372992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372992/commits/3369bd79e297b018859697cbeb9e4969458f7f7e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 31 will be end-of-life soon, as per [release timeline].

[release timeline]: https://www.electronjs.org/docs/latest/tutorial/electron-timelines

(cherry picked from commit fac97652edb1d5c8ac7cb8fcfff7bb29079089ed)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12c9a543d0fe..08377de79cc1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2657,7 +2657,7 @@ with pkgs;
   patool = with python3Packages; toPythonApplication patool;
 
   pocket-casts = callPackage ../applications/audio/pocket-casts {
-    electron = electron_31;
+    electron = electron_32;
   };
 
   pueue = darwin.apple_sdk_11_0.callPackage ../applications/misc/pueue {
