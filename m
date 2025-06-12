From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.scikit-misc: format
Date: Thu, 12 Jun 2025 18:17:34 +0000
Message-ID: <416213.patch.4945a86bbc9a@nixpkgs.nixlore.dev>
In-Reply-To: <416213@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213/commits/4945a86bbc9aa6d1eb1759c359532eeddb519281
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-misc/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
index 740970b69452..bb834dac7c77 100644
--- a/pkgs/development/python-modules/scikit-misc/default.nix
+++ b/pkgs/development/python-modules/scikit-misc/default.nix
@@ -59,7 +59,10 @@ buildPythonPackage rec {
     cd "$(mktemp -d)"
   '';
 
-  pytestFlags = [ "--pyargs" "skmisc" ];
+  pytestFlags = [
+    "--pyargs"
+    "skmisc"
+  ];
 
   pythonImportsCheck = [ "skmisc" ];
 
