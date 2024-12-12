From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lion-pytorch: 0.2.2 -> 0.2.3
Date: Thu, 12 Dec 2024 12:37:31 +0000
Message-ID: <364581.patch.37a6d9176b3e@nixpkgs.nixlore.dev>
In-Reply-To: <364581@nixpkgs.nixlore.dev>
References: <364581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364581/commits/37a6d9176b3ef61e5eee008c9b15f032151b038e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lion-pytorch/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lion-pytorch/default.nix b/pkgs/development/python-modules/lion-pytorch/default.nix
index 4872a41977a6..64c21d87f464 100644
--- a/pkgs/development/python-modules/lion-pytorch/default.nix
+++ b/pkgs/development/python-modules/lion-pytorch/default.nix
@@ -8,15 +8,15 @@
 
 buildPythonPackage rec {
   pname = "lion-pytorch";
-  version = "0.2.2";
+  version = "0.2.3";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "lucidrains";
     repo = "lion-pytorch";
-    rev = "refs/tags/${version}";
-    hash = "sha256-hOPTuXdTrTi/Thv3/5IYqkgH+5cFdzyK1Fshus8u5n0=";
+    tag = version;
+    hash = "sha256-RHixPIZ1kCawWQiqYqLY+c3r6Rg86LKm3tQTyW2BNFU=";
   };
 
   propagatedBuildInputs = [ torch ];
