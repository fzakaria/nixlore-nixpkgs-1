From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.renault-api: 0.6.3 -> 0.6.4
Date: Fri, 11 Dec 2026 15:52:01 +0000
Message-ID: <600860.patch.bd7f1cfe8615@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/bd7f1cfe8615e274a8d9c3214fb26bbed2e00413
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/renault-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/renault-api/default.nix b/pkgs/development/python-modules/renault-api/default.nix
index ba7be2e52c4b..4676d8e5d87e 100644
--- a/pkgs/development/python-modules/renault-api/default.nix
+++ b/pkgs/development/python-modules/renault-api/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "renault-api";
-  version = "0.6.3";
+  version = "0.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "renault-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GymSyI5/nDFQ2Mrh//Q9B77aIR0lfgrTYWWcmdFRnfE=";
+    hash = "sha256-Na8Ifq0rHa0zfoxaNCoSgV5e9SiO1KeKOn/sy4Q2DVA=";
   };
 
   postPatch = ''
