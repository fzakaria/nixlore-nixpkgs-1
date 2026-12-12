From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdupes: 2.4.0 -> 2.5.2
Date: Sat, 12 Dec 2026 00:47:36 +0000
Message-ID: <601109.patch.2d8de5e287e5@nixpkgs.nixlore.dev>
In-Reply-To: <601109@nixpkgs.nixlore.dev>
References: <601109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601109/commits/2d8de5e287e548af47f3e0df3ae2b7ea68751a59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdupes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fd/fdupes/package.nix b/pkgs/by-name/fd/fdupes/package.nix
index 1670297ca335..21e5375ed95b 100644
--- a/pkgs/by-name/fd/fdupes/package.nix
+++ b/pkgs/by-name/fd/fdupes/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fdupes";
-  version = "2.4.0";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "adrianlopezroche";
     repo = "fdupes";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-epregz+i2mML5zCQErQDJFUFUxnUoqcBlUPGPJ4tcmc=";
+    hash = "sha256-tRy0yE+VUtF+osW/7Km3ghMq4WIevwgBRowK0hcu2+8=";
   };
 
   nativeBuildInputs = [
