From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.line-profiler: drop support for python 3.7
Date: Wed, 04 Dec 2024 15:32:08 +0000
Message-ID: <361793.patch.01a5cf08e5c4@nixpkgs.nixlore.dev>
In-Reply-To: <361793@nixpkgs.nixlore.dev>
References: <361793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361793/commits/01a5cf08e5c425c5a6d8799ef552a4d652599e06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/line-profiler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/line-profiler/default.nix b/pkgs/development/python-modules/line-profiler/default.nix
index 11d65dd7c148..91e77789b4b1 100644
--- a/pkgs/development/python-modules/line-profiler/default.nix
+++ b/pkgs/development/python-modules/line-profiler/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   version = "4.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6" || isPyPy;
+  disabled = pythonOlder "3.8" || isPyPy;
 
   src = fetchPypi {
     pname = "line_profiler";
