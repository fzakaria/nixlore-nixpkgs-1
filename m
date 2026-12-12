From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdfium2: 5.15.1 -> 5.15.2
Date: Sat, 12 Dec 2026 04:56:51 +0000
Message-ID: <601165.patch.1170f3123aff@nixpkgs.nixlore.dev>
In-Reply-To: <601165@nixpkgs.nixlore.dev>
References: <601165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601165/commits/1170f3123affa7737bb7323223f695548dd8df39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 403e97234d1e3a7d0c057cdad6d50c9a000a6e77)
---
 pkgs/development/python-modules/pypdfium2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index c7e6ad37ace9..a853f3db30da 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pypdfium2";
-  version = "5.15.1";
+  version = "5.15.2";
   pyproject = true;
 
   # Use pypi source distribution because it includes their ctypegen fork,
   # which saves us some hassle keeping multiple checkouts aligned.
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-tGVqDvziG+fyQpA4zj+7QXZEVl/FCFjmWq7SOAHzPUI=";
+    hash = "sha256-AYUZO73wzDnwvzGVTCXxLtuBBIvLYo6k/D3M+NLOKu8=";
   };
 
   build-system = [
