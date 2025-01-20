From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-zlib: 0.2.1 -> 0.2.2
Date: Mon, 20 Jan 2025 01:17:39 +0000
Message-ID: <375207.patch.30f769f69e0d@nixpkgs.nixlore.dev>
In-Reply-To: <375207@nixpkgs.nixlore.dev>
References: <375207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375207/commits/30f769f69e0dd680001eeee97f6b62051f7926e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-zlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-zlib/package.nix b/pkgs/by-name/gu/guile-zlib/package.nix
index 41b0736528a5..4854622debfb 100644
--- a/pkgs/by-name/gu/guile-zlib/package.nix
+++ b/pkgs/by-name/gu/guile-zlib/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation rec {
   pname = "guile-zlib";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitea {
     domain = "notabug.org";
     owner = "guile-zlib";
     repo = "guile-zlib";
     rev = "v${version}";
-    hash = "sha256-WwvrLZIrv8oSDXckdoG0RaPUQbqr02tdGrcdLYea7ic=";
+    hash = "sha256-aaZhwHimQq408DNtHy442kh/EYdRdxP0Z1tQGDKmkmc=";
   };
 
   strictDeps = true;
