From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oci: 2.192.0 -> 2.194.0
Date: Fri, 11 Dec 2026 16:07:12 +0000
Message-ID: <600889.patch.fec543fcab09@nixpkgs.nixlore.dev>
In-Reply-To: <600889@nixpkgs.nixlore.dev>
References: <600889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600889/commits/fec543fcab0974a6677ac46a4989e48bf9c963a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oci/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 6a247afc9d2b..0c37ac37cb40 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "oci";
-  version = "2.192.0";
+  version = "2.194.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-python-sdk";
     tag = "v${version}";
-    hash = "sha256-fHs86ecOIvAwHldU8JjTICgzVFv2eIbv4lgLY4R2miU=";
+    hash = "sha256-+rzDXyo135k1MM85r2PfYSJaO+2xI22VOZVk1lsd4Qk=";
   };
 
   pythonRelaxDeps = [
