From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynput: 1.7.7 -> 1.8.1
Date: Thu, 20 Mar 2025 11:48:27 +0000
Message-ID: <391546.patch.cd591a2a543b@nixpkgs.nixlore.dev>
In-Reply-To: <391546@nixpkgs.nixlore.dev>
References: <391546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391546/commits/cd591a2a543be03c1545247509d15d7f8847637b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynput/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynput/default.nix b/pkgs/development/python-modules/pynput/default.nix
index 75bf1c748fba..4bd3f66f7d26 100644
--- a/pkgs/development/python-modules/pynput/default.nix
+++ b/pkgs/development/python-modules/pynput/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "pynput";
-  version = "1.7.7";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moses-palmer";
     repo = "pynput";
     tag = "v${version}";
-    hash = "sha256-6PwfFU1f/osEamSX9kxpOl2wDnrQk5qq1kHi2BgSHes=";
+    hash = "sha256-rOkUyreS3JqEyubQUdNLJf5lDuFassDKrQrUXKrKlgI=";
   };
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
