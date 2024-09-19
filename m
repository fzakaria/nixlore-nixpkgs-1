From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sentence-transformers: 3.1.0 -> 3.1.1
Date: Thu, 19 Sep 2024 20:23:26 +0000
Message-ID: <343112.patch.451822a85986@nixpkgs.nixlore.dev>
In-Reply-To: <343112@nixpkgs.nixlore.dev>
References: <343112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343112/commits/451822a8598683b8d429db9a9e9286e35927cbd6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/UKPLab/sentence-transformers/compare/refs/tags/v3.1.0...v3.1.1

Changelog: https://github.com/UKPLab/sentence-transformers/releases/tag/3.1.1
---
 .../python-modules/sentence-transformers/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 2b0177ffc3c4..b9cf305a8d65 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "sentence-transformers";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "UKPLab";
     repo = "sentence-transformers";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Kp0B3+1zK45KypCaxH02U/JdzTBGwFAoxtmzek94QNI=";
+    hash = "sha256-YtAgv0vH2aL7UX3ETVfwDEQYEWYo5Pj/R45CeH7T3BU=";
   };
 
   build-system = [ setuptools ];
