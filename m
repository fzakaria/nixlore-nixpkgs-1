From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gl3w: 0-unstable-2023-10-10 -> 0-unstable-2025-04-08
Date: Tue, 15 Apr 2025 17:39:27 +0000
Message-ID: <398927.patch.f1927b1af954@nixpkgs.nixlore.dev>
In-Reply-To: <398927@nixpkgs.nixlore.dev>
References: <398927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398927/commits/f1927b1af9548d28ed790b79d018515fdb1ec736
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gl3w/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gl3w/package.nix b/pkgs/by-name/gl/gl3w/package.nix
index ed2150bd6be4..ad6297a38205 100644
--- a/pkgs/by-name/gl/gl3w/package.nix
+++ b/pkgs/by-name/gl/gl3w/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "gl3w";
-  version = "0-unstable-2023-10-10";
+  version = "0-unstable-2025-04-08";
 
   src = fetchFromGitHub {
     owner = "skaslev";
     repo = "gl3w";
-    rev = "3a33275633ce4be433332dc776e6a5b3bdea6506";
-    hash = "sha256-kEm5QItpasSFJQ32YBHPpc+itz/nQ8bQMCavbOTGT/w=";
+    rev = "1528d8918447a61e97fe669d7b3e280a60b9a161";
+    hash = "sha256-a3fe67xh2nyIu/ytMb9D8S/7QMz23uJUDX7LOfwIJgU=";
   };
 
   nativeBuildInputs = [
