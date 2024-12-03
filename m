From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/torchtnt/default.nix
Date: Tue, 03 Dec 2024 14:57:55 +0000
Message-ID: <361470.patch.07d388a43bf4@nixpkgs.nixlore.dev>
In-Reply-To: <361470@nixpkgs.nixlore.dev>
References: <361470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361470/commits/07d388a43bf4823500753041a459d49527b0a487
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/torchtnt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchtnt/default.nix b/pkgs/development/python-modules/torchtnt/default.nix
index 78c948823c77..0b1520d50e95 100644
--- a/pkgs/development/python-modules/torchtnt/default.nix
+++ b/pkgs/development/python-modules/torchtnt/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    description = "lightweight library for PyTorch training tools and utilities";
+    description = "Lightweight library for PyTorch training tools and utilities";
     homepage = "https://github.com/pytorch/tnt";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nim65s ];
