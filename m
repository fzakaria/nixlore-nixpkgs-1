From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gudhi: 3.10.1 -> 3.11.0
Date: Tue, 22 Apr 2025 01:49:10 +0000
Message-ID: <400711.patch.2fbfac95bc10@nixpkgs.nixlore.dev>
In-Reply-To: <400711@nixpkgs.nixlore.dev>
References: <400711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400711/commits/2fbfac95bc103786b16737e87d97bb00a6269c45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gudhi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gudhi/default.nix b/pkgs/development/python-modules/gudhi/default.nix
index 064758489e26..145c9158b6a8 100644
--- a/pkgs/development/python-modules/gudhi/default.nix
+++ b/pkgs/development/python-modules/gudhi/default.nix
@@ -21,15 +21,15 @@
 
 buildPythonPackage rec {
   pname = "gudhi";
-  version = "3.10.1";
+  version = "3.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GUDHI";
     repo = "gudhi-devel";
-    rev = "tags/gudhi-release-${version}";
+    tag = "tags/gudhi-release-${version}";
     fetchSubmodules = true;
-    hash = "sha256-zHjSGm3hk3FZQmyQ03y14vJp5xeoofvij1hczKidvVA=";
+    hash = "sha256-EebPvmioTYBv3VR6SNEfiqi2GC4sZn8WEj0fu42B8yM=";
   };
 
   nativeBuildInputs = [
