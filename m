From: "famfo" <famfo@famfo.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] halloy: 2024.12 -> 2024.14
Date: Mon, 25 Nov 2024 14:08:19 +0000
Message-ID: <359000.patch.45e4bbb3b815@nixpkgs.nixlore.dev>
In-Reply-To: <359000@nixpkgs.nixlore.dev>
References: <359000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359000/commits/45e4bbb3b8158b47c71a41c03f77a1f66795a989
X-GitHub-Login: famfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halloy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 670007352477..9934399e6d09 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -18,13 +18,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "halloy";
-  version = "2024.12";
+  version = "2024.14";
 
   src = fetchFromGitHub {
     owner = "squidowl";
     repo = "halloy";
     rev = "refs/tags/${version}";
-    hash = "sha256-NEm6qsU/Kes1rtNCsEauShpJZzrhBtOqo70uzrWpYtE=";
+    hash = "sha256-Tns0Jd5v+lizU7NMVqS/hoqjHhmqrc9VVawjoZvhk78=";
   };
 
   useFetchCargoVendor = true;
