From: "Matthieu Le brazidec (r3v2d0g)" <r3v2d0g@jesus.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cargo-guppy: unstable-2023-10-04 -> unstable-2024-07-29
Date: Wed, 31 Jul 2024 09:54:09 +0000
Message-ID: <331244.patch.75cfcc7a7cbd@nixpkgs.nixlore.dev>
In-Reply-To: <331244@nixpkgs.nixlore.dev>
References: <331244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331244/commits/75cfcc7a7cbd4102e3db8f7bc38739b6564874b6
X-GitHub-Login: r3v2d0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-guppy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-guppy/default.nix b/pkgs/development/tools/rust/cargo-guppy/default.nix
index 13bb3eaff1cf..b19a7c72795c 100644
--- a/pkgs/development/tools/rust/cargo-guppy/default.nix
+++ b/pkgs/development/tools/rust/cargo-guppy/default.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-guppy";
-  version = "unstable-2023-10-04";
+  version = "unstable-2024-07-29";
 
   src = fetchFromGitHub {
     owner = "guppy-rs";
     repo = "guppy";
-    rev = "837d0ae762b9ae79cc8ca5d629842e5ca34293b4";
-    sha256 = "sha256-LWU1yAD/f9w5m522vcKP9D2JusGkwzvfGSGstvFGUpk=";
+    rev = "37e651b65d0d2bbdbccf06376b4b968b1f9ff926";
+    sha256 = "sha256-2CVdSXP1attUxP1ruRdMVb1vKGnr8da7kguWm0sDPcA=";
   };
 
-  cargoHash = "sha256-IyU5fJSFzef8P5v8ILufGcTP3+5Gm0PH4Cox2G5saHw=";
+  cargoHash = "sha256-jtBUCXLjZhEQF/D6xuSp/41ADkAxFcHaMAvWVTkqEPk=";
 
   nativeBuildInputs = [ pkg-config ];
 
