From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xercesc: apply nixfmt
Date: Mon, 31 Mar 2025 21:50:57 +0000
Message-ID: <395024.patch.185740b7e84a@nixpkgs.nixlore.dev>
In-Reply-To: <395024@nixpkgs.nixlore.dev>
References: <395024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395024/commits/185740b7e84aaee68d9400f72903c2abc0dbeaac
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xercesc/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xercesc/package.nix b/pkgs/by-name/xe/xercesc/package.nix
index 7a00d50d5d5f..f6371828525a 100644
--- a/pkgs/by-name/xe/xercesc/package.nix
+++ b/pkgs/by-name/xe/xercesc/package.nix
@@ -14,9 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-lVXx0G+CmH+7RliGJwVRV0BBT9NLTbatLtdqLcCNO94=";
   };
 
-  buildInputs = [
-    curl
-  ];
+  buildInputs = [ curl ];
 
   configureFlags = [
     # Disable SSE2 extensions on platforms for which they are not enabled by default
