From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gpu-screen-recorder-ui: 2.0.1. -> 2.0.3
Date: Fri, 11 Dec 2026 15:01:44 +0000
Message-ID: <600847.patch.1920eedeec8f@nixpkgs.nixlore.dev>
In-Reply-To: <600847@nixpkgs.nixlore.dev>
References: <600847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600847/commits/1920eedeec8fa16a07e2c2f9a16a1550bf983f35
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
index 03166f977439..db7a971bd510 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
@@ -37,7 +37,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-ui";
-  version = "2.0.1";
+  version = "2.0.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
     tag = finalAttrs.version;
-    hash = "sha256-OTWMMeCdc6GvpdRdj6TDyggL+zCMa24I3e4O0wNtfwA=";
+    hash = "sha256-O9NOBXfyZAZbg+80Iqfl1NGxNt5D/AC29CQVCsCpPww=";
   };
 
   depsBuildBuild = [ pkg-config ];
