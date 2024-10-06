From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.circus: add GaetanLepage as maintainer
Date: Sun, 06 Oct 2024 08:47:43 +0000
Message-ID: <346824.patch.ab465eeb20f2@nixpkgs.nixlore.dev>
In-Reply-To: <346824@nixpkgs.nixlore.dev>
References: <346824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346824/commits/ab465eeb20f246862a36e89d95ba9f4a2fb81016
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/circus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/circus/default.nix b/pkgs/development/python-modules/circus/default.nix
index 858b9142121c..e1d975e5b149 100644
--- a/pkgs/development/python-modules/circus/default.nix
+++ b/pkgs/development/python-modules/circus/default.nix
@@ -83,11 +83,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "circus" ];
 
-  meta = with lib; {
+  meta = {
     description = "Process and socket manager";
     homepage = "https://github.com/circus-tent/circus";
     changelog = "https://github.com/circus-tent/circus/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = [ ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
