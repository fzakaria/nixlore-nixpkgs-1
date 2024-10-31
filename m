From: =?utf-8?q?=F0=9D=92=95=F0=9D=92=82=F0=9D=92=8F=F0=9D=92=97=F0=9D=92=8A?= =?utf-8?q?=F0=9D=92=93?= <tanvir.ahmed.tonoy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: 8.2-unstable-2024-10-05 -> 8.2-unstable-2024-10-30
Date: Thu, 31 Oct 2024 07:50:29 +0000
Message-ID: <352555.patch.d6838ca37da5@nixpkgs.nixlore.dev>
In-Reply-To: <352555@nixpkgs.nixlore.dev>
References: <352555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352555/commits/d6838ca37da55762428c57c6d349678a490dc5f8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index a735f2691331..098e7a68be1a 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -9,13 +9,13 @@
 }:
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
-  version = "8.2-unstable-2024-10-05";
+  version = "8.2-unstable-2024-10-30";
 
   src = fetchFromGitHub {
     owner = "pijulius";
     repo = "picom";
-    rev = "9977760e5ace3b17453e3cd89d14bc0f8de5b5f9";
-    hash = "sha256-lqmZqEmD/+qZg+8UOOGJB6L0FdUuZFN5qBdL593RC/A=";
+    rev = "bdbcae085c1ba6c2ec6f21712ed140daaa630d89";
+    hash = "sha256-3S8p4vXfryL3IfWPpjhp1GxqJelHRw5aFI3a+ysRKTU=";
   };
 
   buildInputs = (previousAttrs.buildInputs or [ ]) ++ [ pcre ];
