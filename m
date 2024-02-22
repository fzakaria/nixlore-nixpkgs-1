From: "lolbinarycat" <dogedoge61+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cosh: indent phase bodies
Date: Thu, 22 Feb 2024 00:07:04 +0000
Message-ID: <290513.patch.35d0f7eef48a@nixpkgs.nixlore.dev>
In-Reply-To: <290513@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513/commits/35d0f7eef48a93e159d50118b651090fff743b03
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/co/cosh/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index ac14c45f9cd5..4d9f45ead70b 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -29,16 +29,16 @@ rustPlatform.buildRustPackage rec {
   };
 
   buildPhase = ''
-runHook preBuild
-make prefix=$out all
-runHook postBuild
-'';
+    runHook preBuild
+    make prefix=$out all
+    runHook postBuild
+  '';
 
   installPhase = ''
-runHook preInstall
-make prefix=$out install
-runHook postInstall
-'';
+    runHook preInstall
+    make prefix=$out install
+    runHook postInstall
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/tomhrr/cosh";
