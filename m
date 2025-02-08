From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-graphs: 1.8.2 -> 1.8.4
Date: Sat, 08 Feb 2025 20:27:06 +0000
Message-ID: <380448.patch.b1ea8b414e73@nixpkgs.nixlore.dev>
In-Reply-To: <380448@nixpkgs.nixlore.dev>
References: <380448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380448/commits/b1ea8b414e73498c8b8ec20118a26438e2b84ed8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f59e814255edba848689be6a7b7cb6719ce1398)
---
 pkgs/by-name/gn/gnome-graphs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-graphs/package.nix b/pkgs/by-name/gn/gnome-graphs/package.nix
index a0fe96ddfa92..9bd534fc21b8 100644
--- a/pkgs/by-name/gn/gnome-graphs/package.nix
+++ b/pkgs/by-name/gn/gnome-graphs/package.nix
@@ -18,7 +18,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gnome-graphs";
-  version = "1.8.2";
+  version = "1.8.4";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication rec {
     owner = "World";
     repo = "Graphs";
     rev = "v${version}";
-    hash = "sha256-juKo4pFAjowGaykHkByfA9kEJ68z1ttGhA0OsfHt/XM=";
+    hash = "sha256-up4Hv2gndekDQzEnf7kkskDyRGJ/mqEji7dsuLgnUVI=";
   };
 
   nativeBuildInputs = [
