From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpaperd: 1.0.1 -> 1.1.1
Date: Tue, 03 Dec 2024 16:01:30 +0000
Message-ID: <361478.patch.923776226764@nixpkgs.nixlore.dev>
In-Reply-To: <361478@nixpkgs.nixlore.dev>
References: <361478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361478/commits/9237762267648d71424d9cea35ec79c7887754d6
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes https://github.com/NixOS/nixpkgs/pull/357623

Note: `wpaperd --version` will show 1.0.1 since it wasn't changed for
this release. See https://github.com/danyspin97/wpaperd/commit/459c4e9c8bdd0f8b0572751efc96b59a2dd4cc78
---
 pkgs/by-name/wp/wpaperd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
index fce9bc27cd85..4c90e058a706 100644
--- a/pkgs/by-name/wp/wpaperd/package.nix
+++ b/pkgs/by-name/wp/wpaperd/package.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wpaperd";
-  version = "1.0.1";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "danyspin97";
     repo = "wpaperd";
     rev = version;
-    hash = "sha256-5riZ/6yjgsW++SUIyJP5rFG65tkjJKgtvDLIGaoiHN0=";
+    hash = "sha256-eCD+eNdiVWLEmpkt0EaID534t6eE2OIVCgWMie5kbFE=";
   };
 
-  cargoHash = "sha256-EkCGLxUQeSCR88Y95Hog9TAjpYMmZHlOqEM//ENiCco=";
+  cargoHash = "sha256-BlndjwvVYUaotCMKkArZ4EtFTLVcVhPDiY2QBnc5NUo=";
 
   nativeBuildInputs = [
     pkg-config
