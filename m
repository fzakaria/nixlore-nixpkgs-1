From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armbian-firmware: unstable-2023-09-16 -> unstable-2024-08-15
Date: Fri, 13 Sep 2024 19:59:57 +0000
Message-ID: <341655.patch.fd512b6f1b0b@nixpkgs.nixlore.dev>
In-Reply-To: <341655@nixpkgs.nixlore.dev>
References: <341655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341655/commits/fd512b6f1b0b1f46c241c1908eac7ef3da744e56
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armbian-firmware/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/armbian-firmware/package.nix b/pkgs/by-name/ar/armbian-firmware/package.nix
index 6e97c5908871..e9ba25692c5c 100644
--- a/pkgs/by-name/ar/armbian-firmware/package.nix
+++ b/pkgs/by-name/ar/armbian-firmware/package.nix
@@ -1,13 +1,13 @@
 { stdenvNoCC, lib, fetchFromGitHub }:
 stdenvNoCC.mkDerivation rec {
   pname = "armbian-firmware";
-  version = "unstable-2023-09-16";
+  version = "unstable-2024-08-15";
 
   src = fetchFromGitHub {
     owner = "armbian";
     repo = "firmware";
-    rev = "01f9809bb0c4bd60c0c84b9438486b02d58b03f7";
-    hash = "sha256-ozKADff7lFjIT/Zf5dkNlCe8lOK+kwYb/60NaCJ8i2k=";
+    rev = "511deee7289cb9a5dee6ba142d18a09933d5ba00";
+    hash = "sha256-l5/SEwrkM3nt7/xj1ejAaRwXIvYdlD5Yn8377paBq/k=";
   };
 
   installPhase = ''
