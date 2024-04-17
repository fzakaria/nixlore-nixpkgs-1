From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.editdistpy: drop support for python 3.6
Date: Wed, 17 Apr 2024 16:45:26 +0000
Message-ID: <304837.patch.9e8f3a70da89@nixpkgs.nixlore.dev>
In-Reply-To: <304837@nixpkgs.nixlore.dev>
References: <304837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304837/commits/9e8f3a70da89fbaa85c083a107173de346ba9904
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Radik Islamov <vizid1337@gmail.com>
---
 pkgs/development/python-modules/editdistpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/editdistpy/default.nix b/pkgs/development/python-modules/editdistpy/default.nix
index 213f2d254dfc..0b47711674c4 100644
--- a/pkgs/development/python-modules/editdistpy/default.nix
+++ b/pkgs/development/python-modules/editdistpy/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   version = "0.1.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "mammothb";
