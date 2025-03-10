From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] regolith-rofication: init at 1.5.0
Date: Mon, 10 Mar 2025 06:39:59 +0000
Message-ID: <388609.patch.7c289a57ae29@nixpkgs.nixlore.dev>
In-Reply-To: <388609@nixpkgs.nixlore.dev>
References: <388609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388609/commits/7c289a57ae293f9164d554caebcc300c155ccc65
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regolith-rofication/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/regolith-rofication/package.nix b/pkgs/by-name/re/regolith-rofication/package.nix
index e347d9823bb0..606a4a385a53 100644
--- a/pkgs/by-name/re/regolith-rofication/package.nix
+++ b/pkgs/by-name/re/regolith-rofication/package.nix
@@ -1,7 +1,7 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
+{ lib
+, python3
+, fetchFromGitHub
+,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -16,7 +16,7 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-Bn57hHuW1yGxBBSiqXCIAbhB5ayY9TvZ8Mfn8I47y8E=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [dbus-python pygobject3];
+  propagatedBuildInputs = with python3.pkgs; [ dbus-python pygobject3 ];
 
   build-system = [
     python3.pkgs.setuptools
@@ -34,4 +34,4 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ sandptel ];
     mainProgram = "rofication-daemon";
   };
-}
\ No newline at end of file
+}
