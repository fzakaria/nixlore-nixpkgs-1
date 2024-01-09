From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.py-serializable: refactor
Date: Tue, 09 Jan 2024 08:57:51 +0000
Message-ID: <279760.patch.cf3a576e495c@nixpkgs.nixlore.dev>
In-Reply-To: <279760@nixpkgs.nixlore.dev>
References: <279760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279760/commits/cf3a576e495cf3e41ef4d0d3b5a1c0989d4823c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-serializable/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py-serializable/default.nix b/pkgs/development/python-modules/py-serializable/default.nix
index df2863e5b92b..3f342a1469ca 100644
--- a/pkgs/development/python-modules/py-serializable/default.nix
+++ b/pkgs/development/python-modules/py-serializable/default.nix
@@ -12,7 +12,7 @@
 buildPythonPackage rec {
   pname = "py-serializable";
   version = "0.17.1";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
