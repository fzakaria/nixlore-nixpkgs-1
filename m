From: "lelgenio" <lelgenio@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] menulibre: 2.2.3 -> 2.4.0
Date: Tue, 27 Feb 2024 23:43:23 +0000
Message-ID: <291945.patch.ed9eb92106ad@nixpkgs.nixlore.dev>
In-Reply-To: <291945@nixpkgs.nixlore.dev>
References: <291945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291945/commits/ed9eb92106addcaf17afc31624d59c1b6471959d
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/menulibre/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
index 4ba5ce65bbf8..134c7cc98cc9 100644
--- a/pkgs/by-name/me/menulibre/package.nix
+++ b/pkgs/by-name/me/menulibre/package.nix
@@ -13,13 +13,13 @@
 
 python3Packages.buildPythonApplication rec {
   name = "menulibre";
-  version = "2.2.3";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "bluesabre";
     repo = "menulibre";
     rev = "menulibre-${version}";
-    hash = "sha256-E0ukq3q4YaakOI2mDs3dh0ncZX/dqspCA+97r3JwWyA=";
+    hash = "sha256-IfsuOYP/H3r1GDWMVVSBfYvQS+01VJaAlZu+c05geWg=";
   };
 
   propagatedBuildInputs = with python3Packages; [
