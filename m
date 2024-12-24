From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gumbo: 0.12.2 -> 0.12.3
Date: Tue, 24 Dec 2024 16:17:24 +0000
Message-ID: <367954.patch.f826467add39@nixpkgs.nixlore.dev>
In-Reply-To: <367954@nixpkgs.nixlore.dev>
References: <367954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367954/commits/f826467add3932fb246203b6a450dcae6b5fd918
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://codeberg.org/gumbo-parser/gumbo-parser/releases/tag/0.12.3
---
 pkgs/by-name/gu/gumbo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gumbo/package.nix b/pkgs/by-name/gu/gumbo/package.nix
index f92a3b002989..c4e674255837 100644
--- a/pkgs/by-name/gu/gumbo/package.nix
+++ b/pkgs/by-name/gu/gumbo/package.nix
@@ -5,14 +5,14 @@
 
 stdenv.mkDerivation rec {
   pname = "gumbo";
-  version = "0.12.2";
+  version = "0.12.3";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "gumbo-parser";
     repo = "gumbo-parser";
     rev = version;
-    hash = "sha256-Ug2Qib1T/SOWXLcv7t9kZ2m0PTwzctg/68U2ooeR+tk=";
+    hash = "sha256-C5+MCQ/hC+lfjxPykiAJspYQtI1G7/mFa4XlPrDJl/c=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
