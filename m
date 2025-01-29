From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitama-cpp-result: 10.0.4 -> 11.0.0
Date: Wed, 29 Jan 2025 15:39:41 +0000
Message-ID: <377766.patch.c45c1d39db27@nixpkgs.nixlore.dev>
In-Reply-To: <377766@nixpkgs.nixlore.dev>
References: <377766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377766/commits/c45c1d39db27a34749f3278932a4f8bd239cf17b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitama-cpp-result/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mitama-cpp-result/package.nix b/pkgs/by-name/mi/mitama-cpp-result/package.nix
index 3e7770a0fbf5..0e59ad25ce4f 100644
--- a/pkgs/by-name/mi/mitama-cpp-result/package.nix
+++ b/pkgs/by-name/mi/mitama-cpp-result/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mitama-cpp-result";
-  version = "10.0.4";
+  version = "11.0.0";
 
   src = fetchFromGitHub {
     owner = "LoliGothick";
     repo = "mitama-cpp-result";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EpCLUeDx8RQQWAkv5To9905RI3/svbW6gzHLcFiNbtQ=";
+    hash = "sha256-YqC19AarJgz5CagNI1wyHGJ3xoUeeufDDbjFvQwDOjo=";
   };
 
   nativeBuildInputs = [
