From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gpu-screen-recorder-notification: 1.3.11 -> 1.3.12
Date: Fri, 11 Dec 2026 15:01:43 +0000
Message-ID: <600847.patch.ff5cadeb7b23@nixpkgs.nixlore.dev>
In-Reply-To: <600847@nixpkgs.nixlore.dev>
References: <600847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600847/commits/ff5cadeb7b232281a1ba9e9d2de69620b49de77d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
index 62a88a626db6..5b33a4b8bb8c 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-notification";
-  version = "1.3.11";
+  version = "1.3.12";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder-notification";
     tag = finalAttrs.version;
-    hash = "sha256-fBNZukGrJ8yOfVtFWNelYGFiL4mZlSNuEC7eu5mQiLo=";
+    hash = "sha256-voSwa6XhVyjUEu+Y6DwHvx/0tLrD/IO7wtoLgylgAZU=";
   };
 
   depsBuildBuild = [ pkg-config ];
