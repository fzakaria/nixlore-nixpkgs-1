From: "Matthieu Le brazidec (r3v2d0g)" <r3v2d0g@jesus.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cargo-guppy: unstable-2024-07-29 -> unstable-2025-01-05
Date: Wed, 31 Jul 2024 09:54:13 +0000
Message-ID: <331244.patch.85b24c850977@nixpkgs.nixlore.dev>
In-Reply-To: <331244@nixpkgs.nixlore.dev>
References: <331244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331244/commits/85b24c850977afc6ded0a6d7aaf84bdb0226bbf7
X-GitHub-Login: r3v2d0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-guppy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-guppy/package.nix b/pkgs/by-name/ca/cargo-guppy/package.nix
index aa5eae15cc1e..64c7c1636507 100644
--- a/pkgs/by-name/ca/cargo-guppy/package.nix
+++ b/pkgs/by-name/ca/cargo-guppy/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-guppy";
-  version = "unstable-2024-07-29";
+  version = "unstable-2025-01-05";
 
   src = fetchFromGitHub {
     owner = "guppy-rs";
     repo = "guppy";
-    rev = "37e651b65d0d2bbdbccf06376b4b968b1f9ff926";
-    sha256 = "sha256-2CVdSXP1attUxP1ruRdMVb1vKGnr8da7kguWm0sDPcA=";
+    rev = "78b252665d044488086958e09c29bcd5580c4f41";
+    sha256 = "sha256-+IjtK4kSm2vThgIxDsBLpoh0j9cDhhEqI6Hr2BmC7hc=";
   };
 
-  cargoHash = "sha256-jtBUCXLjZhEQF/D6xuSp/41ADkAxFcHaMAvWVTkqEPk=";
+  cargoHash = "sha256-u39EALYAtS04Bu2bPZsbrJahk8s3aVNdwsosivnTAIk=";
 
   nativeBuildInputs = [ pkg-config ];
 
