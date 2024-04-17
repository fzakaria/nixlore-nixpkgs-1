From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.manim-slides: 5.1.3 -> 5.1.4
Date: Wed, 17 Apr 2024 01:51:48 +0000
Message-ID: <304695.patch.5fced404aed5@nixpkgs.nixlore.dev>
In-Reply-To: <304695@nixpkgs.nixlore.dev>
References: <304695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304695/commits/5fced404aed5b68f14d9cc6c14ab976d9b90321a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manim-slides/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
index ec1811d707d7..8cfc07a89fa0 100644
--- a/pkgs/development/python-modules/manim-slides/default.nix
+++ b/pkgs/development/python-modules/manim-slides/default.nix
@@ -37,7 +37,7 @@
 buildPythonPackage rec {
   pname = "manim-slides";
   format = "pyproject";
-  version = "5.1.3";
+  version = "5.1.4";
 
   disabled = pythonOlder "3.9";
 
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     owner = "jeertmans";
     repo = "manim-slides";
     rev = "refs/tags/v${version}";
-    hash = "sha256-WZR95swapT2Fbu6mbuHLjMu3Okq/wKFabzN7xpZw0/g=";
+    hash = "sha256-PvOJ9o+4hboQRhMcabb7QMjc25xcJpMV92sRqKzZIp8=";
   };
 
   nativeBuildInputs = [ pdm-backend pythonRelaxDepsHook ];
