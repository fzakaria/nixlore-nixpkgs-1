From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pydigiham: 0.6.0 -> 0.6.2
Date: Sat, 22 Feb 2025 18:30:11 +0000
Message-ID: <384311.patch.524e5425474b@nixpkgs.nixlore.dev>
In-Reply-To: <384311@nixpkgs.nixlore.dev>
References: <384311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384311/commits/524e5425474b3d55dff6cc8b34b2206426f11a93
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydigiham/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydigiham/default.nix b/pkgs/development/python-modules/pydigiham/default.nix
index 1bc5fd33e59e..77653bc83c34 100644
--- a/pkgs/development/python-modules/pydigiham/default.nix
+++ b/pkgs/development/python-modules/pydigiham/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pydigiham";
-  version = "0.6.0";
+  version = "0.6.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "jketterl";
     repo = "pydigiham";
     rev = version;
-    hash = "sha256-kiEvQl3SuDnHI4Fh97AarsszHGFt7tbWBvBRW84Qv18=";
+    hash = "sha256-QenoMyVFs8MEDPoMV6TT6XfzktfN/gAMIHR0Scq11wk=";
   };
 
   propagatedBuildInputs = [ digiham ];
