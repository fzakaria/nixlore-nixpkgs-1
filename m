From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qt5Packages.kimageformats: fix build
Date: Sun, 22 Dec 2024 16:57:11 +0000
Message-ID: <367406.patch.ace0ceb2816c@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406/commits/ace0ceb2816c398a9c11727df79f1e869bd82fc2
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kimageformats.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kimageformats.nix b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
index d07bb36ea100..bc1b86099939 100644
--- a/pkgs/development/libraries/kde-frameworks/kimageformats.nix
+++ b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
@@ -30,7 +30,6 @@ mkDerivation {
     qtbase
   ];
   outputs = [ "out" ]; # plugins only
-  CXXFLAGS = "-I${getDev ilmbase}/include/OpenEXR";
   cmakeFlags = [
     "-DKIMAGEFORMATS_HEIF=ON"
   ];
