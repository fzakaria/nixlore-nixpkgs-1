From: "Alex" <12470950+alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] gaphor: 2.8.2 -> 2.25.1 Formatting
Date: Sun, 02 Jun 2024 14:59:41 +0000
Message-ID: <316688.patch.d56dc8f89080@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688/commits/d56dc8f890806b38737020aa062f8ad802fe1a22
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/better-exceptions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
index f90eb25adf5b..be3efcdb5e43 100644
--- a/pkgs/development/python-modules/better-exceptions/default.nix
+++ b/pkgs/development/python-modules/better-exceptions/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi
+  fetchPypi,
 }:
 
 buildPythonPackage rec {
@@ -22,4 +22,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/qix-/better-exceptions";
     license = licenses.mit;
   };
-}
\ No newline at end of file
+}
