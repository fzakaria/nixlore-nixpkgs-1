From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.wapp: 0-unstable-2024-05-23 -> 0-unstable-2024-11-22
Date: Tue, 26 Nov 2024 14:08:57 +0000
Message-ID: <359298.patch.27c78777e4b5@nixpkgs.nixlore.dev>
In-Reply-To: <359298@nixpkgs.nixlore.dev>
References: <359298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359298/commits/27c78777e4b53e15c8cbb69a8882fa0550511940
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/wa/wapp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/wa/wapp/package.nix b/pkgs/development/tcl-modules/by-name/wa/wapp/package.nix
index fc7e14205f9f..993f6c0b3588 100644
--- a/pkgs/development/tcl-modules/by-name/wa/wapp/package.nix
+++ b/pkgs/development/tcl-modules/by-name/wa/wapp/package.nix
@@ -2,11 +2,11 @@
 
 mkTclDerivation {
   pname = "wapp";
-  version = "0-unstable-2024-05-23";
+  version = "0-unstable-2024-11-22";
 
   src = fetchurl {
-    url = "https://wapp.tcl-lang.org/home/raw/98f23b2160bafc41f34be8e5d8ec414c53d33412eb2f724a07f2476eaf04ac6f?at=wapp.tcl";
-    hash = "sha256-A+Ml5h5C+OMoDQtAoB9lHgYEK1A7qHExT3p46PHRTYg=";
+    url = "https://wapp.tcl-lang.org/home/raw/3b1ce7c0234b4b2750deadc80f524ed28e835aa5e741bf3fe63b416a16a55699?at=wapp.tcl";
+    hash = "sha256-0e9yTVFYj1tYGU7EiXRPw35qfDzckzz4i3RV/8TttGw=";
   };
 
   dontUnpack = true;
