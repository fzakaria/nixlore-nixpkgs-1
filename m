From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exprtk: 0.0.2 -> 0.0.3
Date: Mon, 02 Dec 2024 07:41:04 +0000
Message-ID: <361003.patch.59837600cd88@nixpkgs.nixlore.dev>
In-Reply-To: <361003@nixpkgs.nixlore.dev>
References: <361003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361003/commits/59837600cd886b383e5a3dd620114ec3df49ecc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exprtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exprtk/package.nix b/pkgs/by-name/ex/exprtk/package.nix
index 90fe883a2766..2aaa803431c6 100644
--- a/pkgs/by-name/ex/exprtk/package.nix
+++ b/pkgs/by-name/ex/exprtk/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exprtk";
-  version = "0.0.2";
+  version = "0.0.3";
 
   src = fetchFromGitHub {
     owner = "ArashPartow";
     repo = pname;
     rev = version;
-    hash = "sha256-ZV5nS6wEbKfzXhfXEtVlkwaEtxpTOYQaGlaxKx3FIvE=";
+    hash = "sha256-A4UzNYZZGgTJOw9G4Jg1wJZhxguFRohNEcwmwUOAX18=";
   };
 
   dontBuild = true;
