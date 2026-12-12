From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marko: 2.2.5 -> 2.2.6
Date: Sat, 12 Dec 2026 11:58:49 +0000
Message-ID: <601293.patch.51aea69399f7@nixpkgs.nixlore.dev>
In-Reply-To: <601293@nixpkgs.nixlore.dev>
References: <601293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601293/commits/51aea69399f755ff84f96fbd10a3c35554531db1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212115849.z1IhThkxnxwHuF7NEAk1kDDkJI6P_4Cg30GopNZQz58@z>

---
 pkgs/development/python-modules/marko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marko/default.nix b/pkgs/development/python-modules/marko/default.nix
index 93d84f5e3e75..ff2f78e77ee0 100644
--- a/pkgs/development/python-modules/marko/default.nix
+++ b/pkgs/development/python-modules/marko/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "marko";
-  version = "2.2.5";
+  version = "2.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frostming";
     repo = "marko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YFFv49JILk1VB8KhK3d0IK1A9fShFyy1Qvk7hGO45PM=";
+    hash = "sha256-w0YAC+r5F34wReYH9C7cAcYS3HeMPtErYa9T2mtDx1w=";
   };
 
   build-system = [ pdm-backend ];
