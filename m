From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmware-horizon-client: 2312.1 ->
Date: Sun, 12 May 2024 19:32:19 +0000
Message-ID: <311151.patch.de61bb15c07c@nixpkgs.nixlore.dev>
In-Reply-To: <311151@nixpkgs.nixlore.dev>
References: <311151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311151/commits/de61bb15c07c95149d6729c73715515aa3137144
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/vmware-horizon-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
index 6b1630594be0..5a92a817be9f 100644
--- a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
+++ b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
@@ -11,7 +11,7 @@
 , configText ? ""
 }:
 let
-  version = "2312.1";
+  version = "";
 
   sysArch =
     if stdenv.hostPlatform.system == "x86_64-linux" then "x64"
@@ -37,7 +37,7 @@ let
     inherit version;
     src = fetchurl {
       url = "https://download3.vmware.com/software/CART25FQ1_LIN_2312.1_TARBALL/VMware-Horizon-Client-Linux-2312.1-8.12.1-23543969.tar.gz";
-      sha256 = "23d18be2955ba60ab3cca941a529fa3b804af97ebf1602d246ca6147cced8135";
+      sha256 = "I9GL4pVbpgqzzKlBpSn6O4BK+X6/FgLSRsphR8ztgTU=";
     };
     nativeBuildInputs = [ makeWrapper ];
     installPhase = ''
