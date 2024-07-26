From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collector: 1.0.1 -> 0-unstable-2024-08-02
Date: Fri, 26 Jul 2024 11:58:56 +0000
Message-ID: <330156.patch.e25534387aec@nixpkgs.nixlore.dev>
In-Reply-To: <330156@nixpkgs.nixlore.dev>
References: <330156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330156/commits/e25534387aecd720abebd6436e99864e180827f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/collector/package.nix b/pkgs/by-name/co/collector/package.nix
index 894fa663a554..61f6f2e07a8b 100644
--- a/pkgs/by-name/co/collector/package.nix
+++ b/pkgs/by-name/co/collector/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "collector";
-  version = "1.0.1";
+  version = "0-unstable-2024-08-02";
 
   src = fetchFromGitHub {
     owner = "mijorus";
     repo = "collector";
-    rev = "d98a11c65c7de054cb894aeb4b5e963aeb83c0d8";
-    hash = "sha256-un+PvLAHfosX9jWExepWDbDKev7D9TAu+XfOFm7xOyA=";
+    rev = "7c83ef15ec6189005e63a036f00699adf1cb7132";
+    hash = "sha256-WTNisQuwtyjZ73cVPhuCQkf7FkpAvNx3BrxjpzKc1/s=";
   };
 
   nativeBuildInputs = [
