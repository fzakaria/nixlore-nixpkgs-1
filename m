From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2025-02-04 -> 0-unstable-2025-02-28
Date: Fri, 28 Feb 2025 21:48:39 +0000
Message-ID: <385910.patch.e1d59939172d@nixpkgs.nixlore.dev>
In-Reply-To: <385910@nixpkgs.nixlore.dev>
References: <385910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385910/commits/e1d59939172dbc7f407a5a5c5eaab28b5e992860
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 68449c4518b4..8bd2bad265df 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -49,13 +49,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2025-02-04";
+  version = "0-unstable-2025-02-28";
 
   src = fetchFromGitHub {
     owner = "LadybirdWebBrowser";
     repo = "ladybird";
-    rev = "b8537f760d4390120574be1a6a53ea08fbe1b943";
-    hash = "sha256-61Zw1FQFgtaYaRWfwGVwwV5AUrSCSUydXoCYCSe2STE=";
+    rev = "ea3b7efd91619cd30e555636f255ff7c14dd6a28";
+    hash = "sha256-BfUDpRZTw7N+jP6z8FWVaOkkFtBicHlQ3gTNgR6IDEs=";
   };
 
   postPatch = ''
