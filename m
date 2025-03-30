From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] spliit: 1.19.0 -> 1.19.1
Date: Sun, 30 Mar 2025 14:08:32 +0000
Message-ID: <394621.patch.e14fc9ffd39a@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/e14fc9ffd39afd0fa3937f615d0328fed72faac6
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spliit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
index 20cc9b425f5d..05bc3ce78623 100644
--- a/pkgs/by-name/sp/spliit/package.nix
+++ b/pkgs/by-name/sp/spliit/package.nix
@@ -10,20 +10,20 @@
 
 buildNpmPackage rec {
   pname = "spliit";
-  version = "1.19.0";
+  version = "1.19.1";
 
   src = fetchFromGitHub {
     owner = "spliit-app";
     repo = "spliit";
     tag = version;
-    hash = "sha256-lIfP3Ybos0j6bTS4rDLSK/QeTUR3IRJxCeMaCjzu9l8=";
+    hash = "sha256-a2xz91g2tCkW+Si5mN2VQ29BE1PXHg4BBNdYt/gnIUs=";
   };
 
   preBuild = ''
     prisma generate
   '';
 
-  npmDepsHash = "sha256-RbUC92Ik0T9Tfe103srPkmZ5Ji5gNAmfxmkAB1WnL90=";
+  npmDepsHash = "sha256-XBaFjoJpB6jE97G4hADdHRyywUn8gcgY0fb3DpV3NsE=";
 
   buildInputs = [
     openssl
