From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python312Packages.sarif-tools: 2.0.0 -> 3.0.0
Date: Fri, 12 Jul 2024 19:31:46 +0000
Message-ID: <326636.patch.e1c1e9680ebe@nixpkgs.nixlore.dev>
In-Reply-To: <326636@nixpkgs.nixlore.dev>
References: <326636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326636/commits/e1c1e9680ebe1095034279faf8364d9266ad9194
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sarif-tools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sarif-tools/default.nix b/pkgs/development/python-modules/sarif-tools/default.nix
index 911e21198b8a..c499d021447d 100644
--- a/pkgs/development/python-modules/sarif-tools/default.nix
+++ b/pkgs/development/python-modules/sarif-tools/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "sarif-tools";
-  version = "2.0.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "sarif-tools";
-    rev = "v${version}";
-    hash = "sha256-80amYGnf7xZdpxzTjBGwgg39YN/jJsEkTm0uAlVbH0w=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MYwhewUTZ3Wl93p6bN3+bHqtXz+BAlAhte+JaetPQYU=";
   };
 
   disabled = pythonOlder "3.8";
