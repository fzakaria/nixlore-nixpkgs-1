From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.qutip: 5.0.4 -> 5.1.0
Date: Mon, 11 Nov 2024 07:41:07 +0000
Message-ID: <355146.patch.76ea0b046423@nixpkgs.nixlore.dev>
In-Reply-To: <355146@nixpkgs.nixlore.dev>
References: <355146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355146/commits/76ea0b0464231d289b7cd600a06cdb94df934dc3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qutip/qutip/compare/refs/tags/v5.0.4...v5.1.0

Changelog: https://github.com/qutip/qutip/releases/tag/v5.1.0
---
 pkgs/development/python-modules/qutip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 8bf11e644f24..0a09eeac1c91 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "qutip";
-  version = "5.0.4";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qutip";
     repo = "qutip";
     tag = "v${version}";
-    hash = "sha256-KT5Mk0w6EKTUZzGRnQ6XQPZfH5ZXVuiD+EwSflNqHNo=";
+    hash = "sha256-8P95uAalMeGXWNG8J8Rf/eg0x1K62o9rKjmDrB8KGRo=";
   };
 
   postPatch = ''
