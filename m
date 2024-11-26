From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aravis: 0.8.33 -> 0.9.0
Date: Tue, 26 Nov 2024 01:48:06 +0000
Message-ID: <359168.patch.dfd89b25382f@nixpkgs.nixlore.dev>
In-Reply-To: <359168@nixpkgs.nixlore.dev>
References: <359168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359168/commits/dfd89b25382fde0ac736b415c7d8d95e79585356
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aravis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
index deeed9ebc9cd..3c59a57dee2e 100644
--- a/pkgs/by-name/ar/aravis/package.nix
+++ b/pkgs/by-name/ar/aravis/package.nix
@@ -29,13 +29,13 @@ assert enableViewer -> wrapGAppsHook3 != null;
 
 stdenv.mkDerivation rec {
   pname = "aravis";
-  version = "0.8.33";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "AravisProject";
     repo = pname;
     rev = version;
-    sha256 = "sha256-D6zcTCaFJxJ2VhhsgEFu5+3Xx1MJov4ryrtA0VkjZlY=";
+    sha256 = "sha256-wwR3slLh1x6iRiKrIXPOCg7igLHLbvCz5fDStuGxSIM=";
   };
 
   outputs = [ "bin" "dev" "out" "lib" ];
