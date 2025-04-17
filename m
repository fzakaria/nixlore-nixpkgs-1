From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.waymax: fix version
Date: Thu, 17 Apr 2025 07:37:51 +0000
Message-ID: <399406.patch.81d5c7c96a64@nixpkgs.nixlore.dev>
In-Reply-To: <399406@nixpkgs.nixlore.dev>
References: <399406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399406/commits/81d5c7c96a64aaea6e5d4201ef02201039663669
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/waymax/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/waymax/default.nix b/pkgs/development/python-modules/waymax/default.nix
index 9ece18dacaee..6fb36ddcf8b8 100644
--- a/pkgs/development/python-modules/waymax/default.nix
+++ b/pkgs/development/python-modules/waymax/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage {
   pname = "waymax";
-  version = "0-unstable-2025-03-25";
+  version = "0-unstable-2024-03-23";
   pyproject = true;
 
   src = fetchFromGitHub {
