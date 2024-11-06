From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-gtk-theme: 0-unstable-2024-10-29 -> 0-unstable-2024-11-06
Date: Wed, 06 Nov 2024 20:03:55 +0000
Message-ID: <354075.patch.f74897794392@nixpkgs.nixlore.dev>
In-Reply-To: <354075@nixpkgs.nixlore.dev>
References: <354075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354075/commits/f748977943928c649202ae43aadc8dc3486363f9
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-gtk-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-gtk-theme/package.nix b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
index 62f290fa70d1..00a3f052847e 100644
--- a/pkgs/by-name/ma/matrix-gtk-theme/package.nix
+++ b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
@@ -70,13 +70,13 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2024-10-29";
+    version = "0-unstable-2024-11-06";
 
     src = fetchFromGitHub {
       owner = "D3vil0p3r";
       repo = "Matrix-GTK-Theme";
-      rev = "15a799b6e2bd7f3ad89eaffa7d26beebf09b9e68";
-      hash = "sha256-gyKHOS3hEppOvc10u8T5wGWlVrFSC29MofMHjEcf8i4=";
+      rev = "a91254e5827f5fb331308ecf893881bc9643f01a";
+      hash = "sha256-XiXKzXzzWcJIfEV8ngczovyjCqH7uX8tToihq66q+jo=";
     };
 
     propagatedUserEnvPkgs = [ gtk-engine-murrine ];
