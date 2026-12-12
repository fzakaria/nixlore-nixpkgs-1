From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 341 -> 342
Date: Sat, 12 Dec 2026 10:24:41 +0000
Message-ID: <601234.patch.f5afdcd0082a@nixpkgs.nixlore.dev>
In-Reply-To: <601234@nixpkgs.nixlore.dev>
References: <601234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601234/commits/f5afdcd0082a7be35d5b7721e91ba88658eb3f81
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://diffoscope.org/news/diffoscope-342-released/
---
 pkgs/by-name/di/diffoscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index f33e9207317e..138092acac5e 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "341";
+  version = "342";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-wcta4UMCqE4IB7smgPYfg6S4Z3UiRqpCZ/i8F/zVQro=";
+    hash = "sha256-BOP6fM8nlTwkCqh6Elod5TggTIgM5nBHaQFuBDOd3ls=";
   };
 
   outputs = [
