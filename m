From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.debianbts: update disabled
Date: Sun, 05 Nov 2023 10:03:06 +0000
Message-ID: <265626.patch.8eee5785cf91@nixpkgs.nixlore.dev>
In-Reply-To: <265626@nixpkgs.nixlore.dev>
References: <265626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265626/commits/8eee5785cf91e84867b71cf1b005b3d2ef3c9fb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/debianbts/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/debianbts/default.nix b/pkgs/development/python-modules/debianbts/default.nix
index d29dbea5a924..ee1c888a368a 100644
--- a/pkgs/development/python-modules/debianbts/default.nix
+++ b/pkgs/development/python-modules/debianbts/default.nix
@@ -3,7 +3,8 @@
 , fetchPypi
 , nix-update-script
 , pysimplesoap
-, pytest , pytest-xdist
+, pytest
+, pytest-xdist
 , pythonOlder
 , setuptools
 }:
@@ -13,7 +14,7 @@ buildPythonPackage rec {
   version = "4.0.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
   passthru.updateScript = nix-update-script { };
 
   src = fetchPypi {
