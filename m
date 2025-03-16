From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro-shaders-slang: 0-unstable-2025-02-27 -> 0-unstable-2025-03-13
Date: Sun, 16 Mar 2025 03:45:13 +0000
Message-ID: <390289.patch.36166ea79864@nixpkgs.nixlore.dev>
In-Reply-To: <390289@nixpkgs.nixlore.dev>
References: <390289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390289/commits/36166ea79864a5f89336f46cd7a2029e7d4cf91c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretro-shaders-slang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
index 5b3a38f36ceb..adbc3ca89e7b 100644
--- a/pkgs/by-name/li/libretro-shaders-slang/package.nix
+++ b/pkgs/by-name/li/libretro-shaders-slang/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "libretro-shaders-slang";
-  version = "0-unstable-2025-02-27";
+  version = "0-unstable-2025-03-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "slang-shaders";
-    rev = "19341d662833b237150b50bc105a4843bd17f53c";
-    hash = "sha256-J8Bdqa8d79Jszdjmtaa5xRfe+qZ8gkwRdQS4XFqOwcU=";
+    rev = "25311dc03332d9ef2dff8d9d06c611d828028fac";
+    hash = "sha256-nmDjjQgxpZcddOHlBAE9CKdR95u+6lEYXcmIwH9RHXo=";
   };
 
   dontConfigure = true;
