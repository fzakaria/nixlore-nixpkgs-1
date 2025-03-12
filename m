From: "Ulrik Strid" <ulrik@strid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdotool: 0.2.1 -> 0.2.2-pre
Date: Wed, 12 Mar 2025 16:09:27 +0000
Message-ID: <389273.patch.f082f2ad17b1@nixpkgs.nixlore.dev>
In-Reply-To: <389273@nixpkgs.nixlore.dev>
References: <389273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389273/commits/f082f2ad17b1865633174c912afc56e6ed6de14e
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to have integration working in streamcontroller
---
 pkgs/by-name/kd/kdotool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kd/kdotool/package.nix b/pkgs/by-name/kd/kdotool/package.nix
index af34ec89ce41..f63b96ef0898 100644
--- a/pkgs/by-name/kd/kdotool/package.nix
+++ b/pkgs/by-name/kd/kdotool/package.nix
@@ -7,18 +7,18 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  version = "0.2.1";
+  version = "0.2.2-pre";
   pname = "kdotool";
 
   src = fetchFromGitHub {
     owner = "jinliu";
     repo = "kdotool";
     rev = "v${version}";
-    hash = "sha256-ogdZziNV4b3h9LiEyWFrD/I/I4k8Z5rNFTNjQpWBQtg=";
+    hash = "sha256-qx4bWAFQcoLM/r4aNzmoZdjclw8ccAW8lKLda6ON1aQ=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-eA74jvXVPtiE6K+OMJg99wM2q0DwxSHVJ5YZ9h37b/A=";
+  cargoHash = "sha256-ASR2zMwVCKeEZPYQNoO54J00eZyTn1i6FE0NBCJWSCs=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dbus ];
