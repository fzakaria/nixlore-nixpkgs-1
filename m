From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gumbo: 0.12.3 -> 0.13.0
Date: Sat, 25 Jan 2025 06:58:47 +0000
Message-ID: <376594.patch.85a56d384842@nixpkgs.nixlore.dev>
In-Reply-To: <376594@nixpkgs.nixlore.dev>
References: <376594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376594/commits/85a56d3848425e40baa2f633054be3597f373c01
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://codeberg.org/gumbo-parser/gumbo-parser/releases/tag/0.13.0
---
 pkgs/by-name/gu/gumbo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gumbo/package.nix b/pkgs/by-name/gu/gumbo/package.nix
index c4e674255837..21886b96e9ed 100644
--- a/pkgs/by-name/gu/gumbo/package.nix
+++ b/pkgs/by-name/gu/gumbo/package.nix
@@ -5,14 +5,14 @@
 
 stdenv.mkDerivation rec {
   pname = "gumbo";
-  version = "0.12.3";
+  version = "0.13.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "gumbo-parser";
     repo = "gumbo-parser";
     rev = version;
-    hash = "sha256-C5+MCQ/hC+lfjxPykiAJspYQtI1G7/mFa4XlPrDJl/c=";
+    hash = "sha256-QpGOBKNPBryCXZKKEQMv9TXJiNyXESBFiR4wM0lmjiI=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
