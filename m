From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymc: fix hash
Date: Thu, 03 Apr 2025 13:09:59 +0000
Message-ID: <395758.patch.463ae4e169bf@nixpkgs.nixlore.dev>
In-Reply-To: <395758@nixpkgs.nixlore.dev>
References: <395758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395758/commits/463ae4e169bfe4da74f30e9ee4eaa6d1844b42aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index a420212baea0..7e9aa1bfa8f2 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${version}";
-    hash = "sha256-NQYvtt/cjssJ7Lv3RyDeBMQByKMmt1p0X9F+LqhtTV4=";
+    hash = "sha256-ssqupNgR5MjcKu/dZFiT9RBM/fdgLPnXOyMOmkDwzlk=";
   };
 
   build-system = [
