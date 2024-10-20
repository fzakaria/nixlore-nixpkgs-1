From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pypoint: 3.0.0 -> 3.0.1
Date: Sun, 20 Oct 2024 12:44:51 +0000
Message-ID: <350017.patch.3c1d64dade2a@nixpkgs.nixlore.dev>
In-Reply-To: <350017@nixpkgs.nixlore.dev>
References: <350017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350017/commits/3c1d64dade2ab7469b96c429d256ce264aba444a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypoint/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pypoint/default.nix b/pkgs/development/python-modules/pypoint/default.nix
index d7062da6c80b..c144811f9a03 100644
--- a/pkgs/development/python-modules/pypoint/default.nix
+++ b/pkgs/development/python-modules/pypoint/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pypoint";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fredrike";
     repo = "pypoint";
-    rev = "v${version}";
-    hash = "sha256-Ri+vf/vnjQQ+9eZ1Gzt+v68FAxVGt0IY9S3SpeVem3A=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9z9VcY42uHIksIvDU1Vz+kvXNmrCu08fGB/waQahmyg=";
   };
 
   build-system = [ setuptools ];
