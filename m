From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] orthanc-framework: remove `outputs` attribute
Date: Sun, 20 Apr 2025 21:46:48 +0000
Message-ID: <400396.patch.f2004e84f639@nixpkgs.nixlore.dev>
In-Reply-To: <400396@nixpkgs.nixlore.dev>
References: <400396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400396/commits/f2004e84f6397220d60c46b2037f1f046086a151
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthanc-framework/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/or/orthanc-framework/package.nix b/pkgs/by-name/or/orthanc-framework/package.nix
index 037044b68a6f..e19bd8331e79 100644
--- a/pkgs/by-name/or/orthanc-framework/package.nix
+++ b/pkgs/by-name/or/orthanc-framework/package.nix
@@ -18,10 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
     ;
 
   sourceRoot = "${finalAttrs.src.name}/OrthancFramework/SharedLibrary";
-  outputs = [
-    "out"
-    "dev"
-  ];
 
   buildInputs = orthanc.buildInputs ++ [
     icu
