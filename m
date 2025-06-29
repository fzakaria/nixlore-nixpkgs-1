From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anyascii: 0.3.2 -> 0.3.3
Date: Sun, 29 Jun 2025 05:49:20 +0000
Message-ID: <420927.patch.74fc212df690@nixpkgs.nixlore.dev>
In-Reply-To: <420927@nixpkgs.nixlore.dev>
References: <420927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420927/commits/74fc212df690cafced2496e801a84069d353e24c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyascii/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anyascii/default.nix b/pkgs/development/python-modules/anyascii/default.nix
index 6cd446695917..9304eec42f13 100644
--- a/pkgs/development/python-modules/anyascii/default.nix
+++ b/pkgs/development/python-modules/anyascii/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "anyascii";
-  version = "0.3.2";
+  version = "0.3.3";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nV0y74RP4iW4vHy6f5UFNPrk2iepvzpr6iyw6kbORzA=";
+    hash = "sha256-yU6d2dR7PZSU7KMF/vlEfQC0vxoyr/hap0b6Psf7lcM=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
