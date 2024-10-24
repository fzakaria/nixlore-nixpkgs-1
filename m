From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] bepasty: remove deprecated codecov dependency
Date: Thu, 24 Oct 2024 06:02:20 +0000
Message-ID: <350862.patch.d013122dd0ec@nixpkgs.nixlore.dev>
In-Reply-To: <350862@nixpkgs.nixlore.dev>
References: <350862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350862/commits/d013122dd0ecaaf80406ac3d14b4ab22185dd6f2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bepasty/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
index 8e9b0ce6e094..8e67cbab6111 100644
--- a/pkgs/tools/misc/bepasty/default.nix
+++ b/pkgs/tools/misc/bepasty/default.nix
@@ -54,7 +54,6 @@ bepastyPython.pkgs.buildPythonPackage rec {
 
   nativeCheckInputs = with bepastyPython.pkgs; [
     build
-    codecov
     flake8
     pytestCheckHook
     pytest-cov
