From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azmq: pin to boost 1.83
Date: Thu, 01 May 2025 20:24:01 +0000
Message-ID: <403429.patch.f1734abc898a@nixpkgs.nixlore.dev>
In-Reply-To: <403429@nixpkgs.nixlore.dev>
References: <403429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403429/commits/f1734abc898a6b3fa143644bf6e30e0e7da47862
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azmq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azmq/package.nix b/pkgs/by-name/az/azmq/package.nix
index 9083b28085bc..85bd155514f2 100644
--- a/pkgs/by-name/az/azmq/package.nix
+++ b/pkgs/by-name/az/azmq/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  boost,
+  boost183,
   cmake,
   ninja,
   zeromq,
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    boost
+    boost183
     catch2
     zeromq
   ];
