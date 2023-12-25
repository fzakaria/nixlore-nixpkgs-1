From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yo: 4.3.1 -> 5.0.0
Date: Mon, 25 Dec 2023 06:27:45 +0000
Message-ID: <276636.patch.781987f98387@nixpkgs.nixlore.dev>
In-Reply-To: <276636@nixpkgs.nixlore.dev>
References: <276636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276636/commits/781987f98387b741ca27ee7d8aa67555d6128c0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/yo/default.nix b/pkgs/development/tools/yo/default.nix
index 325939a7609b..64d08cf7472c 100644
--- a/pkgs/development/tools/yo/default.nix
+++ b/pkgs/development/tools/yo/default.nix
@@ -5,16 +5,16 @@
 
 buildNpmPackage rec {
   pname = "yo";
-  version = "4.3.1";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "yeoman";
     repo = "yo";
     rev = "v${version}";
-    hash = "sha256-vnvcg3hvAYcqS11enBEHtpTwTOy4puY5i/6zPOHCywo=";
+    hash = "sha256-0UkDANW58OZcEXGAgZ0Omob2AWyO6WszbN1nHLavdsM=";
   };
 
-  npmDepsHash = "sha256-QkEPaepvI6NfEEmqnVA4Xx/tByn6goyGWVpoJNMigd8=";
+  npmDepsHash = "sha256-z0ZYrIk7FJXBsZJ72LiBWXJMI7FrCP/EjSTgqis+zIs=";
 
   dontNpmBuild = true;
 
