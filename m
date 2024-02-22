From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uxn: unstable-2024-02-15 -> unstable-2024-02-25
Date: Thu, 22 Feb 2024 09:00:30 +0000
Message-ID: <290602.patch.8527e1fad4a1@nixpkgs.nixlore.dev>
In-Reply-To: <290602@nixpkgs.nixlore.dev>
References: <290602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290602/commits/8527e1fad4a16aa0593cacbec5b08a663c72169f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ux/uxn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
index 8ac219beccac..be74a5abe0c0 100644
--- a/pkgs/by-name/ux/uxn/package.nix
+++ b/pkgs/by-name/ux/uxn/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uxn";
-  version = "unstable-2024-02-15";
+  version = "unstable-2024-02-25";
 
   src = fetchFromSourcehut {
     owner = "~rabbits";
     repo = "uxn";
-    rev = "c37d2cd75c855d0932a93cd8fdadd1db00b05e48";
-    hash = "sha256-O8XN0+ixo2xMXtJkEoJAqrKZ1M4s4YoHSxKWGOUyl1k=";
+    rev = "7fc1b0887fc608c9496743ad762cd409636fbef1";
+    hash = "sha256-j/jGGUL5ZyN0iFnflM4aMYzN7xkHiYSiJA4PUl+Y+4M=";
   };
 
   outputs = [ "out" "projects" ];
