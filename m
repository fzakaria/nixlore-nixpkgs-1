From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnf4: 4.18.1 -> 4.18.2
Date: Fri, 08 Dec 2023 11:00:55 +0000
Message-ID: <272880.patch.8d3648aa0845@nixpkgs.nixlore.dev>
In-Reply-To: <272880@nixpkgs.nixlore.dev>
References: <272880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272880/commits/8d3648aa084554d895df1b9b3d194de25a4751a0
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnf4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dnf4/default.nix b/pkgs/development/python-modules/dnf4/default.nix
index a40e22a4317f..2638b29c15bf 100644
--- a/pkgs/development/python-modules/dnf4/default.nix
+++ b/pkgs/development/python-modules/dnf4/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "dnf4";
-  version = "4.18.1";
+  version = "4.18.2";
   format = "other";
 
   outputs = [ "out" "man" ];
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "rpm-software-management";
     repo = "dnf";
     rev = version;
-    hash = "sha256-pgS4y87HbFiaS+fftdhKHOZAl2hYTUds3XVXUuQN6tU=";
+    hash = "sha256-WOLVKsrHp0V0wMXXRf1hrxsxuVv2bFOKIw8Aitz0cac=";
   };
 
   patches = [
