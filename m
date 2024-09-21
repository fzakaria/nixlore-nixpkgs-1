From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: rolling-2404 -> rolling-2409
Date: Sat, 21 Sep 2024 21:44:23 +0000
Message-ID: <343587.patch.d6a09f399c98@nixpkgs.nixlore.dev>
In-Reply-To: <343587@nixpkgs.nixlore.dev>
References: <343587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343587/commits/d6a09f399c98ca7d8eec84006cdc4cd0da8af8b0
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest git commit.
---
 pkgs/tools/security/john/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
index 5f27e61ec39f..8b3655fe2153 100644
--- a/pkgs/tools/security/john/default.nix
+++ b/pkgs/tools/security/john/default.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation rec {
   pname = "john";
-  version = "rolling-2404";
+  version = "rolling-2409";
 
   src = fetchFromGitHub {
     owner = "openwall";
     repo = "john";
-    rev = "f9fedd238b0b1d69181c1fef033b85c787e96e57";
-    hash = "sha256-zvoN+8Sx6qpVg2JeRLOIH1ehfl3tFTv7r5wQZ44Qsbc=";
+    rev = "63f6c352b6c82241b33d95a87e1cd01b42ffd29e";
+    hash = "sha256-maONzqz+yTqXE1vuKk9axSQwpzPgrGtOfWBAhJJBijw=";
   };
 
   patches = lib.optionals withOpenCL [
