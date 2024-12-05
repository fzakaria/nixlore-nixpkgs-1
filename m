From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanopb: 0.4.9 -> 0.4.9.1
Date: Thu, 05 Dec 2024 10:13:03 +0000
Message-ID: <362032.patch.8edc70ed5b74@nixpkgs.nixlore.dev>
In-Reply-To: <362032@nixpkgs.nixlore.dev>
References: <362032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362032/commits/8edc70ed5b74bfc86f3e6e8340a1d55884524b88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanopb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nanopb/package.nix b/pkgs/by-name/na/nanopb/package.nix
index bd8c4356e877..a2f341594f9e 100644
--- a/pkgs/by-name/na/nanopb/package.nix
+++ b/pkgs/by-name/na/nanopb/package.nix
@@ -58,13 +58,13 @@ let
 in
 {
   pname = "nanopb";
-  version = "0.4.9";
+  version = "0.4.9.1";
 
   src = fetchFromGitHub {
     owner = "nanopb";
     repo = "nanopb";
     rev = self.version;
-    hash = "sha256-zXhUEajCZ24VA/S0pSFewz096s8rmhKARSWbSC5TdAg=";
+    hash = "sha256-bMSZZaF8egAegi3enCM+DRyxOrPoWKAKybvWsrKZEDc=";
   };
 
   dontPatch = true;
