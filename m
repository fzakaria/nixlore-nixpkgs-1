From: "Hollow Man" <hollowman@opensuse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-pdf: 0.1.10 -> 0.1.11
Date: Thu, 20 Feb 2025 10:54:31 +0000
Message-ID: <383619.patch.355bab5e2e70@nixpkgs.nixlore.dev>
In-Reply-To: <383619@nixpkgs.nixlore.dev>
References: <383619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383619/commits/355bab5e2e706803d231e4c1ef61149de305a5b7
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hollow Man <hollowman@opensuse.org>
---
 pkgs/by-name/md/mdbook-pdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-pdf/package.nix b/pkgs/by-name/md/mdbook-pdf/package.nix
index 7be57a06b55d..be67ff34b5db 100644
--- a/pkgs/by-name/md/mdbook-pdf/package.nix
+++ b/pkgs/by-name/md/mdbook-pdf/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mdbook-pdf";
-  version = "0.1.10";
+  version = "0.1.11";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-zRoO84ij7zF1I8ijXS/oApMKfS3e04+5/CgahAemqCA=";
+    hash = "sha256-1VMVobiRCCUv8aWLxNbaDSvNs1Pt2jlsVPzfrieOudc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-cZNTfhrpuEoAXviog/qq2PWii/wycxxq5l/vFHW1f6k=";
+  cargoHash = "sha256-t3dlmeJNaHySIhJdJmSaeS0mXM7TgAUa/0hcG06lHvo=";
 
   nativeBuildInputs = [ pkg-config ];
 
