From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plugp100: 5.1.4 -> 5.1.5
Date: Sat, 12 Jul 2025 17:45:13 +0000
Message-ID: <424647.patch.b2f396c9465b@nixpkgs.nixlore.dev>
In-Reply-To: <424647@nixpkgs.nixlore.dev>
References: <424647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424647/commits/b2f396c9465b46b75af03a666ded3d2749f6820e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plugp100/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
index 2164b86790bc..de9c7beb41cc 100644
--- a/pkgs/development/python-modules/plugp100/default.nix
+++ b/pkgs/development/python-modules/plugp100/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "plugp100";
-  version = "5.1.4";
+  version = "5.1.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "petretiandrea";
     repo = "plugp100";
     tag = version;
-    sha256 = "sha256-a/Rv5imVJOJNaLzPozK8+XMZZsR5HyIXbCmq2Flkd+I=";
+    sha256 = "sha256-bPjgyScHxiUke/M5S6BOw7df7wbNuSy5ouVIK5guWxw=";
   };
 
   propagatedBuildInputs = [
