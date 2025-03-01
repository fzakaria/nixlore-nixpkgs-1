From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.types-lxml: 2024.12.13 -> 2025.02.24
Date: Sat, 01 Mar 2025 20:26:35 +0000
Message-ID: <386200.patch.90914f256c59@nixpkgs.nixlore.dev>
In-Reply-To: <386200@nixpkgs.nixlore.dev>
References: <386200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386200/commits/90914f256c592d4512ecf8706d21d097a26dbd96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-lxml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
index df4ed0262b68..63d684e2d4a5 100644
--- a/pkgs/development/python-modules/types-lxml/default.nix
+++ b/pkgs/development/python-modules/types-lxml/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "types-lxml";
-  version = "2024.12.13";
+  version = "2025.02.24";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "abelcheung";
     repo = "types-lxml";
     tag = version;
-    hash = "sha256-iqIOwQIg6EB/m8FIoUzkvh1W0w4bKmS9zi4Z+5qlC+0=";
+    hash = "sha256-LkE4APp1r8mTofaTfOvrc8qRHQYRs3VQhRrdXKdBW/Q=";
   };
 
   build-system = [ pdm-backend ];
