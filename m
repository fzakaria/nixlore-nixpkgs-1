From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.klein: unstable-2022-06-26 -> 23.5.0
Date: Tue, 17 Oct 2023 05:03:26 +0000
Message-ID: <261562.patch.6b3cc8375ae1@nixpkgs.nixlore.dev>
In-Reply-To: <261562@nixpkgs.nixlore.dev>
References: <261562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261562/commits/6b3cc8375ae14d25e358fa7f3b49d2cc9f25acf5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/twisted/klein/compare/d8c2b92a3c77aa64c596696fb6f07172ecf94a74...23.5.0
---
 pkgs/development/python-modules/klein/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/klein/default.nix b/pkgs/development/python-modules/klein/default.nix
index 641388fbdd57..1abf1ea53161 100644
--- a/pkgs/development/python-modules/klein/default.nix
+++ b/pkgs/development/python-modules/klein/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "klein";
-  version = "unstable-2022-06-26";
+  version = "23.5.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -26,8 +26,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "twisted";
     repo = pname;
-    rev = "d8c2b92a3c77aa64c596696fb6f07172ecf94a74";
-    hash = "sha256-RDZqavkteUbARV78OctZtLIrE4RoYDVAanjwE5i/ZeM=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-2oU1HGBkBXjrpMvsiHgbAJ4M/5650ZjJkwo/Yk4nz3I=";
   };
 
   propagatedBuildInputs = [
