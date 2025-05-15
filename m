From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orthanc-plugin-dicomweb: 1.18 -> 1.20
Date: Thu, 15 May 2025 17:47:05 +0000
Message-ID: <407407.patch.4be1260cef46@nixpkgs.nixlore.dev>
In-Reply-To: <407407@nixpkgs.nixlore.dev>
References: <407407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407407/commits/4be1260cef463c29709994055d0e05cd90d6f2bc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
index 40e0cdf16ce1..e05ca1302a72 100644
--- a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
+++ b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
@@ -39,12 +39,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "orthanc-plugin-dicomweb";
-  version = "1.18";
+  version = "1.20";
 
   src = fetchhg {
     url = "https://orthanc.uclouvain.be/hg/orthanc-dicomweb/";
     rev = "OrthancDicomWeb-${finalAttrs.version}";
-    hash = "sha256-ee271Fcu8yi1gZpTWrCuqhsBdFcPR/JK/fsnJg8PwIc=";
+    hash = "sha256-p1n4YAFC3W2B2YYsFm/1cJ/zqLsrycJgkMrcXFf/3Xk=";
   };
 
   postPatch = ''
