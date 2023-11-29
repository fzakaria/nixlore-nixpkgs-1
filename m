From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.zamg: modernize
Date: Wed, 29 Nov 2023 22:29:53 +0000
Message-ID: <271045.patch.e79e4fa3f2d8@nixpkgs.nixlore.dev>
In-Reply-To: <271045@nixpkgs.nixlore.dev>
References: <271045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271045/commits/e79e4fa3f2d85925f18c3c8ed876d3db575f21a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zamg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zamg/default.nix b/pkgs/development/python-modules/zamg/default.nix
index 5a4836a2a396..5138ebd1319a 100644
--- a/pkgs/development/python-modules/zamg/default.nix
+++ b/pkgs/development/python-modules/zamg/default.nix
@@ -10,7 +10,7 @@
 buildPythonPackage rec {
   pname = "zamg";
   version = "0.3.3";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
