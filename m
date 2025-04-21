From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.proglog: 0.1.10 -> 0.1.11
Date: Mon, 21 Apr 2025 01:32:31 +0000
Message-ID: <400434.patch.66cba74a3d3c@nixpkgs.nixlore.dev>
In-Reply-To: <400434@nixpkgs.nixlore.dev>
References: <400434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400434/commits/66cba74a3d3c4ecf2a3a906e087befedd1300070
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proglog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proglog/default.nix b/pkgs/development/python-modules/proglog/default.nix
index ebb674d14bda..116b61f646e1 100644
--- a/pkgs/development/python-modules/proglog/default.nix
+++ b/pkgs/development/python-modules/proglog/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "proglog";
-  version = "0.1.10";
+  version = "0.1.11";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ZYwoycguTK6y8l9Ij/+c6s4i+NabFdDByG1kJ15N2rQ=";
+    hash = "sha256-zjWg+dEVPmnQBjza5uby2HCPoKWI/E4IlQG3cAXnKIQ=";
   };
 
   propagatedBuildInputs = [ tqdm ];
