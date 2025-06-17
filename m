From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ignition: 2.1.1 -> 2.21.0
Date: Tue, 17 Jun 2025 21:19:20 +0000
Message-ID: <417653.patch.5617735f3633@nixpkgs.nixlore.dev>
In-Reply-To: <417653@nixpkgs.nixlore.dev>
References: <417653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417653/commits/5617735f3633cf414869e574b7d99429a35a1345
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/ignition/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ig/ignition/package.nix b/pkgs/by-name/ig/ignition/package.nix
index 285bdfb7d6e1..1581aea5f59b 100644
--- a/pkgs/by-name/ig/ignition/package.nix
+++ b/pkgs/by-name/ig/ignition/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ignition";
-  version = "2.1.1";
+  version = "2.21.0";
 
   src = fetchFromGitHub {
     owner = "flattool";
