From: "Jess" <jess@jessie.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skia: 129-unstable-2024-09-18 -> 134-unstable-2025-04-25
Date: Sat, 24 May 2025 06:28:29 +0000
Message-ID: <410416.patch.a2df2989fcb0@nixpkgs.nixlore.dev>
In-Reply-To: <410416@nixpkgs.nixlore.dev>
References: <410416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410416/commits/a2df2989fcb0f7daabdc77efb7a15d849831f19a
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
index 42ed364948a9..ae3523542f67 100644
--- a/pkgs/by-name/sk/skia/package.nix
+++ b/pkgs/by-name/sk/skia/package.nix
@@ -30,13 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
   # Version from https://skia.googlesource.com/skia/+/refs/heads/main/RELEASE_NOTES.md
   # or https://chromiumdash.appspot.com/releases
   # plus date of the tip of the corresponding chrome/m$version branch
-  version = "129-unstable-2024-09-18";
+  version = "134-unstable-2025-04-25";
 
   src = fetchgit {
     url = "https://skia.googlesource.com/skia.git";
     # Tip of the chrome/m$version branch
-    rev = "dda581d538cb6532cda841444e7b4ceacde01ec9";
-    hash = "sha256-NZiZFsABebugszpYsBusVlTYnYda+xDIpT05cZ8Jals=";
+    rev = "1b5d2171f74cb88d877d818c207daf6041d5d0a6";
+    hash = "sha256-B/m8PK2mAgk46Xv8T0WM1eb4On1wUtEGFB8tVTyWuT8=";
   };
 
   postPatch = ''
