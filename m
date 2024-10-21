From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.clickclick: 1.2.2 -> 20.10.2
Date: Mon, 21 Oct 2024 06:32:06 +0000
Message-ID: <350156.patch.c50fa5688015@nixpkgs.nixlore.dev>
In-Reply-To: <350156@nixpkgs.nixlore.dev>
References: <350156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350156/commits/c50fa5688015c3057902ce17446cc9e29d14b4ce
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't provide changelogs,
but the diff reveals no substantial changes:
https://codeberg.org/hjacobs/python-clickclick/compare/1.2.2...20.10.2
---
 pkgs/development/python-modules/clickclick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
index f3352cd062c4..515bbbe509d5 100644
--- a/pkgs/development/python-modules/clickclick/default.nix
+++ b/pkgs/development/python-modules/clickclick/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "clickclick";
-  version = "1.2.2";
+  version = "20.10.2";
   format = "setuptools";
 
   src = fetchFromGitea {
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "hjacobs";
     repo = "python-clickclick";
     rev = version;
-    sha256 = "1rij9ws9nhsmagiy1vclzliiqfkxi006rf65qvrw1k3sm2s8p5g0";
+    hash = "sha256-gefU6CI4ibtvonsaKZmuffuUNUioBn5ODs72BI5zXOw=";
   };
 
   nativeCheckInputs = [
