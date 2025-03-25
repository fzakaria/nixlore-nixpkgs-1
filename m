From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.deepsearch-toolkit: relax certifi dependency
Date: Tue, 25 Mar 2025 22:51:17 +0000
Message-ID: <393232.patch.d82ca0ade9b1@nixpkgs.nixlore.dev>
In-Reply-To: <393232@nixpkgs.nixlore.dev>
References: <393232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393232/commits/d82ca0ade9b1c0663dafe2e8b7ee9ca06c1d2894
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deepsearch-toolkit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/deepsearch-toolkit/default.nix b/pkgs/development/python-modules/deepsearch-toolkit/default.nix
index d1b25adba3d5..876837e372d0 100644
--- a/pkgs/development/python-modules/deepsearch-toolkit/default.nix
+++ b/pkgs/development/python-modules/deepsearch-toolkit/default.nix
@@ -57,6 +57,7 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
+    "certifi"
     "urllib3"
   ];
 
