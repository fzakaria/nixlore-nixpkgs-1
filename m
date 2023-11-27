From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsraft: 0.21 -> 0.22
Date: Mon, 27 Nov 2023 09:45:36 +0000
Message-ID: <270385.patch.fa07281c0b78@nixpkgs.nixlore.dev>
In-Reply-To: <270385@nixpkgs.nixlore.dev>
References: <270385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270385/commits/fa07281c0b78c42ffc396a505a8dcfbc7fefcc5e
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix the repository name, as the release notes apply

update hash
---
 pkgs/by-name/ne/newsraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newsraft/package.nix b/pkgs/by-name/ne/newsraft/package.nix
index b18fcb43191b..0555f1f4b9b6 100644
--- a/pkgs/by-name/ne/newsraft/package.nix
+++ b/pkgs/by-name/ne/newsraft/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation rec {
   pname = "newsraft";
-  version = "0.21";
+  version = "0.22";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
-    owner = "grisha";
+    owner = "newsraft";
     repo = "newsraft";
     rev = "newsraft-${version}";
-    hash = "sha256-vnLlozzPIk3F2U2ZvOClHnpmkXx4fc0pM1X4hFXM2Pg=";
+    hash = "sha256-QjIADDk1PSZP89+G7B1Bpu3oTEAykD4RJYghZnMJKho=";
   };
 
   nativeBuildInputs = [ pkg-config ];
