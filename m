From: "Tomas Krupka" <6817216+krupkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpano: 0.17.0 -> 0.18.1
Date: Sun, 11 Feb 2024 20:20:24 +0000
Message-ID: <288132.patch.e35d0cc0b52a@nixpkgs.nixlore.dev>
In-Reply-To: <288132@nixpkgs.nixlore.dev>
References: <288132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288132/commits/e35d0cc0b52aba427b92c520b5f2c0c6b9670d5c
X-GitHub-Login: krupkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/xpano/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/xpano/default.nix b/pkgs/applications/graphics/xpano/default.nix
index c52d729f9b51..3ba27e66e66f 100644
--- a/pkgs/applications/graphics/xpano/default.nix
+++ b/pkgs/applications/graphics/xpano/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xpano";
-  version = "0.17.0";
+  version = "0.18.1";
 
   src = fetchFromGitHub {
     owner = "krupkat";
     repo = pname;
     rev = "v${version}";
-    sha256 = "aKO9NYHFjb69QopseNOJvUvvVT1povP9tyGSOHJFWVo=";
+    sha256 = "iPGvCJz2iywpSePBZ3c8OiccKfwaGAToGaJfRhruUPk=";
     fetchSubmodules = true;
   };
 
