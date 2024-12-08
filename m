From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/45] python312Packages.hassil: 1.7.4 -> 2.0.5
Date: Sun, 08 Dec 2024 16:08:20 +0000
Message-ID: <363268.patch.6860096612d0@nixpkgs.nixlore.dev>
In-Reply-To: <363268@nixpkgs.nixlore.dev>
References: <363268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363268/commits/6860096612d0e9e13fedfaa2219ef335df847ff7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant/hassil/blob/2.0.5/CHANGELOG.md
---
 pkgs/development/python-modules/hassil/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hassil/default.nix b/pkgs/development/python-modules/hassil/default.nix
index 30b18f830366..5fe012e54966 100644
--- a/pkgs/development/python-modules/hassil/default.nix
+++ b/pkgs/development/python-modules/hassil/default.nix
@@ -17,7 +17,7 @@
 
 let
   pname = "hassil";
-  version = "1.7.4";
+  version = "2.0.5";
 in
 buildPythonPackage {
   inherit pname version;
@@ -28,8 +28,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "home-assistant";
     repo = "hassil";
-    rev = "refs/tags/${version}";
-    hash = "sha256-FRP5iVE2KBiHVriWhnYxWFff0y4q2/gC9iO8ZzN3AbI=";
+    tag = "v${version}";
+    hash = "sha256-e6Y0GGURGKzbX1dniBbYEJB9K3/R84n3UmnMO0HPPPo=";
   };
 
   build-system = [ setuptools ];
