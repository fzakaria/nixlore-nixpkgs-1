From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frostwire: fix incorrect hash
Date: Thu, 09 May 2024 19:42:16 +0000
Message-ID: <310416.patch.c4a9c96a003c@nixpkgs.nixlore.dev>
In-Reply-To: <310416@nixpkgs.nixlore.dev>
References: <310416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310416/commits/c4a9c96a003c84335f216d32e52bc165fd9499f6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/frostwire/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/frostwire/default.nix b/pkgs/applications/networking/p2p/frostwire/default.nix
index 9f4261e07c81..9ac924ddd7ac 100644
--- a/pkgs/applications/networking/p2p/frostwire/default.nix
+++ b/pkgs/applications/networking/p2p/frostwire/default.nix
@@ -39,7 +39,7 @@ let
     '';
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-r6YSrbSJbM3063JrX4tCVKFrJxTaLN4Trc+33jzpwcE=";
+    outputHash = "sha256-T3XYnTboPzq2KoR6H4yZj0ZrTZImptz7XhzfyIOlP/E=";
   };
 
 in stdenv.mkDerivation {
@@ -94,6 +94,5 @@ in stdenv.mkDerivation {
     license = licenses.gpl2;
     maintainers = with maintainers; [ gavin ];
     platforms = [ "x86_64-darwin" "x86_64-linux" "i686-linux" ];
-    broken = true; # at 2022-09-30, errors with changing hash.
   };
 }
