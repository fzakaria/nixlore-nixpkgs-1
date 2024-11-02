From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] higan: 115-unstable-2024-02-17 -> 115-unstable-2024-09-04
Date: Sat, 02 Nov 2024 12:08:54 +0000
Message-ID: <353102.patch.ecaa6df0629c@nixpkgs.nixlore.dev>
In-Reply-To: <353102@nixpkgs.nixlore.dev>
References: <353102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353102/commits/ecaa6df0629c12222fb13e5ae67cf2b1b9312bf6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/higan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/higan/package.nix b/pkgs/by-name/hi/higan/package.nix
index 01cad29145c2..59558b72e00c 100644
--- a/pkgs/by-name/hi/higan/package.nix
+++ b/pkgs/by-name/hi/higan/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "higan";
-  version = "115-unstable-2024-02-17";
+  version = "115-unstable-2024-09-04";
 
   src = fetchFromGitHub {
     owner = "higan-emu";
     repo = "higan";
-    rev = "ba4b918c0bbcc302e0d5d2ed70f2c56214d62681";
-    hash = "sha256-M8WaPrOPSRKxhYcf6ffNkDzITkCltNF9c/zl0GmfJrI=";
+    rev = "a03b2e94c620eb12ab6f9936aee50e4389bee2ff";
+    hash = "sha256-VpwHjA0LufKDnGRAS906Qh3R2pVt4uUGXxsRcca9SyM=";
   };
 
   nativeBuildInputs =
