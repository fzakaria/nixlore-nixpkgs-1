From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libweaver: 0-unstable-2026-07-25 -> 0-unstable-2026-12-10
Date: Thu, 03 Sep 2026 00:36:22 +0000
Message-ID: <559334.patch.150c0be34e1a@nixpkgs.nixlore.dev>
In-Reply-To: <559334@nixpkgs.nixlore.dev>
References: <559334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559334/commits/150c0be34e1a99f9ea8cb694324d7f0cc96501a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libweaver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libweaver/package.nix b/pkgs/by-name/li/libweaver/package.nix
index 575cbf400b18..f0f135f7c8a2 100644
--- a/pkgs/by-name/li/libweaver/package.nix
+++ b/pkgs/by-name/li/libweaver/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libweaver";
-  version = "0-unstable-2026-07-25";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "isledecomp";
     repo = "SIEdit";
-    rev = "abb6d47139d7a03c5c1bad9b89e2267849e27904";
-    hash = "sha256-T+w8aR/W19bVsK+cFWZpbB4uhPcE27Yz2yMbhzzMNnA=";
+    rev = "e4b6565374cdfda4dfe6285b621f9a8ce4f73a4b";
+    hash = "sha256-ppiWedk6YO3qKO0TkIbhrpSOqC3biZoX0KnHxDAKRrw=";
   };
 
   strictDeps = true;
