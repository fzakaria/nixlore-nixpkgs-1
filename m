From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.scikit-bio: 0.6.0 -> 0.6.1
Date: Tue, 18 Jun 2024 23:27:44 +0000
Message-ID: <320899.patch.b6c61f2019d5@nixpkgs.nixlore.dev>
In-Reply-To: <320899@nixpkgs.nixlore.dev>
References: <320899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320899/commits/b6c61f2019d5ac0f0fec5a037cc98606c825b2e5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-bio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
index 7068063a8cb5..38bcfb052244 100644
--- a/pkgs/development/python-modules/scikit-bio/default.nix
+++ b/pkgs/development/python-modules/scikit-bio/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "scikit-bio";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-bio";
     repo = "scikit-bio";
     rev = "refs/tags/${version}";
-    hash = "sha256-v8/r52pJpMi34SekPQBf7CqRbs+ZEyPR3WO5RBB7uKg=";
+    hash = "sha256-QEwqqPxGcsTCySNwgwwJGnpvycDPV2ZkADqTFNCbjPw=";
   };
 
   build-system = [
