From: "Martin Knudsen" <martin.knudsen@otto.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shortcat: 0.11.0 -> 0.11.4
Date: Tue, 20 Aug 2024 14:35:06 +0000
Message-ID: <336075.patch.9c79955b9fb5@nixpkgs.nixlore.dev>
In-Reply-To: <336075@nixpkgs.nixlore.dev>
References: <336075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336075/commits/9c79955b9fb55f28f0064d726fb372e98e4428ea
X-GitHub-Login: mknudsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/shortcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/shortcat/default.nix b/pkgs/os-specific/darwin/shortcat/default.nix
index 59009fede2b2..e67e230a46b9 100644
--- a/pkgs/os-specific/darwin/shortcat/default.nix
+++ b/pkgs/os-specific/darwin/shortcat/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "shortcat";
-  version = "0.11.0";
+  version = "0.11.4";
 
   src = fetchurl {
     url = "https://files.shortcat.app/releases/v${version}/Shortcat.zip";
-    sha256 = "sha256-P8NQy9odWOD8wRHBTmaNH7OCXXvgQsMiI169KfsAABU=";
+    sha256 = "sha256-0uhAGU5y98oOLAlM7Uu4dWyK85RfNR5c8z3U7LHi8g8=";
   };
 
   sourceRoot = "Shortcat.app";
