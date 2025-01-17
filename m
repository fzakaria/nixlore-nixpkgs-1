From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torch-audiomentations: 0.11.1 -> 0.12.0
Date: Fri, 17 Jan 2025 06:12:54 +0000
Message-ID: <374466.patch.a513ed07d46b@nixpkgs.nixlore.dev>
In-Reply-To: <374466@nixpkgs.nixlore.dev>
References: <374466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374466/commits/a513ed07d46b96c84747516d2a725902559535b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch-audiomentations/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch-audiomentations/default.nix b/pkgs/development/python-modules/torch-audiomentations/default.nix
index 45bd654c6f6c..cee42c5024a6 100644
--- a/pkgs/development/python-modules/torch-audiomentations/default.nix
+++ b/pkgs/development/python-modules/torch-audiomentations/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "torch-audiomentations";
-  version = "0.11.1";
+  version = "0.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "asteroid-team";
     repo = "torch-audiomentations";
     tag = "v${version}";
-    hash = "sha256-0+5wc+mP4c221q6mdaqPalfumTOtdnkjnIPtLErOp9E=";
+    hash = "sha256-5ccVO1ECiIn0q7m8ZLHxqD2fhaXeMDKUEswa49dRTsY=";
   };
 
   pythonRelaxDeps = [ "torchaudio" ];
