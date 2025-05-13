From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.qcengine: update homepage
Date: Tue, 13 May 2025 09:36:21 +0000
Message-ID: <406724.patch.31495cd4a3a2@nixpkgs.nixlore.dev>
In-Reply-To: <406724@nixpkgs.nixlore.dev>
References: <406724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406724/commits/31495cd4a3a29ec8f4687cd12d90d986d09dc898
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qcengine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qcengine/default.nix b/pkgs/development/python-modules/qcengine/default.nix
index 80a77ecdc606..666d819d94d4 100644
--- a/pkgs/development/python-modules/qcengine/default.nix
+++ b/pkgs/development/python-modules/qcengine/default.nix
@@ -39,9 +39,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Quantum chemistry program executor and IO standardizer (QCSchema) for quantum chemistry";
-    mainProgram = "qcengine";
-    homepage = "http://docs.qcarchive.molssi.org/projects/qcelemental/";
+    homepage = "https://molssi.github.io/QCElemental/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ sheepforce ];
+    mainProgram = "qcengine";
   };
 }
