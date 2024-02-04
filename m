From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wxmaxima.src: use hash instead of sha256
Date: Sun, 04 Feb 2024 07:22:00 +0000
Message-ID: <286230.patch.cb6c4d8ac0ea@nixpkgs.nixlore.dev>
In-Reply-To: <286230@nixpkgs.nixlore.dev>
References: <286230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286230/commits/cb6c4d8ac0eaaa95c869f00e6958678922733b4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/applications/science/math/wxmaxima/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/wxmaxima/default.nix b/pkgs/applications/science/math/wxmaxima/default.nix
index bd3a5be6b7c3..345542503a37 100644
--- a/pkgs/applications/science/math/wxmaxima/default.nix
+++ b/pkgs/applications/science/math/wxmaxima/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs:{
     owner = "wxMaxima-developers";
     repo = "wxmaxima";
     rev = "Version-${finalAttrs.version}";
-    sha256 = "sha256-X4nx8zARToogQS4bfkv3CbsS2qU2uL9BBYw0Lw7QC18=";
+    hash = "sha256-X4nx8zARToogQS4bfkv3CbsS2qU2uL9BBYw0Lw7QC18=";
   };
 
   buildInputs = [
