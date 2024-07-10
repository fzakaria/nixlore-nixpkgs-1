From: "aveltras" <romain.viallard@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] houdini: 20.0.688 -> 20.5.278
Date: Wed, 10 Jul 2024 19:41:27 +0000
Message-ID: <326175.patch.776b5806109b@nixpkgs.nixlore.dev>
In-Reply-To: <326175@nixpkgs.nixlore.dev>
References: <326175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326175/commits/776b5806109bce48d5dd02f3891efce57828a3ed
X-GitHub-Login: aveltras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/houdini/runtime.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
index ef96a689b291..f7498901a01d 100644
--- a/pkgs/applications/misc/houdini/runtime.nix
+++ b/pkgs/applications/misc/houdini/runtime.nix
@@ -1,11 +1,11 @@
 { lib, stdenv, requireFile, callPackage}:
 
 callPackage ./runtime-build.nix rec {
-  version = "20.0.688";
+  version = "20.5.278";
   eulaDate = "2021-10-13";
   src = requireFile rec {
     name = "houdini-${version}-linux_x86_64_gcc11.2.tar.gz";
-    sha256 = "99f9088824c328de9d351f037f26ff1cba960fbd9b4e2ed1d52601680d3512a6";
+    sha256 = "09sdm2lmzasc5gkk2mapwzrrx6x99wlrxlrpk1myrfz242i016iv";
     url = "https://www.sidefx.com/download/daily-builds/?production=true";
   };
 }
