From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pecan: format
Date: Thu, 12 Jun 2025 18:17:32 +0000
Message-ID: <416213.patch.04f9b96e20df@nixpkgs.nixlore.dev>
In-Reply-To: <416213@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213/commits/04f9b96e20df6f66ad5ddb57917d214a0d26c18c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pecan/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pecan/default.nix b/pkgs/development/python-modules/pecan/default.nix
index 79aa04d75e77..86349d5b3336 100644
--- a/pkgs/development/python-modules/pecan/default.nix
+++ b/pkgs/development/python-modules/pecan/default.nix
@@ -45,7 +45,10 @@ buildPythonPackage rec {
     webtest
   ];
 
-  pytestFlags = [ "--pyargs" "pecan" ];
+  pytestFlags = [
+    "--pyargs"
+    "pecan"
+  ];
 
   pythonImportsCheck = [ "pecan" ];
 
