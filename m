From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.viewstate: 0.4.3 -> 0.6.0
Date: Sun, 29 Sep 2024 16:52:50 +0000
Message-ID: <345326.patch.1aeb12a6ef77@nixpkgs.nixlore.dev>
In-Reply-To: <345326@nixpkgs.nixlore.dev>
References: <345326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345326/commits/1aeb12a6ef777c1358215f3f89339d2045391c54
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viewstate/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/viewstate/default.nix b/pkgs/development/python-modules/viewstate/default.nix
index 27cb972bb780..d3824b2c36a3 100644
--- a/pkgs/development/python-modules/viewstate/default.nix
+++ b/pkgs/development/python-modules/viewstate/default.nix
@@ -8,15 +8,15 @@
 
 buildPythonPackage rec {
   pname = "viewstate";
-  version = "0.4.3";
+  version = "0.6.0";
   format = "setuptools";
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
     owner = "yuvadm";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "15s0n1lhkz0zwi33waqkkjipal3f7s45rxsj1bw89xpr4dj87qx5";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-cXT5niE3rNdqmNqnITWy9c9/MF0gZ6LU2i1uzfOzkUI=";
   };
 
   nativeCheckInputs = [ pytest ];
