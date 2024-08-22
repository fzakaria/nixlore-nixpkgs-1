From: "hexacera" <qyao@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1: 2.1.2 -> 2.2.0
Date: Thu, 22 Aug 2024 15:31:35 +0000
Message-ID: <336564.patch.17c9dc89607b@nixpkgs.nixlore.dev>
In-Reply-To: <336564@nixpkgs.nixlore.dev>
References: <336564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336564/commits/17c9dc89607b35948c2aa611ef5b638e543c6d5e
X-GitHub-Login: hexacera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://gitlab.com/AOMediaCodec/SVT-AV1/-/tags/v2.2.0
---
 pkgs/tools/video/svt-av1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/video/svt-av1/default.nix b/pkgs/tools/video/svt-av1/default.nix
index 4ffa2892195c..e9d2c4b571fe 100644
--- a/pkgs/tools/video/svt-av1/default.nix
+++ b/pkgs/tools/video/svt-av1/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1";
-  version = "2.1.2";
+  version = "2.2.0";
 
   src = fetchFromGitLab {
     owner = "AOMediaCodec";
     repo = "SVT-AV1";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jrfnUcDTbrf3wWs0D57ueeLmndhpOQChM7gBB14MzcQ=";
+    hash = "sha256-LkTcy+CiuhlRnQsjNMA0hTVRVx7pbYs1ujMWjLrhvEU=";
   };
 
   nativeBuildInputs = [
