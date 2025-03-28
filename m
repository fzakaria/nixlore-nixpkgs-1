From: "Omar Jatoi" <git@omarjatoi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scala-next: 3.6.3 -> 3.6.4
Date: Fri, 28 Mar 2025 13:13:08 +0000
Message-ID: <394000.patch.112e7ced3374@nixpkgs.nixlore.dev>
In-Reply-To: <394000@nixpkgs.nixlore.dev>
References: <394000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394000/commits/112e7ced337482a97838c0f5b1ce046656fbe298
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scala-next/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scala-next/package.nix b/pkgs/by-name/sc/scala-next/package.nix
index 093bdac0b6e2..d43b3d0a184d 100644
--- a/pkgs/by-name/sc/scala-next/package.nix
+++ b/pkgs/by-name/sc/scala-next/package.nix
@@ -1,10 +1,10 @@
 { scala, fetchurl }:
 
 scala.bare.overrideAttrs (oldAttrs: {
-  version = "3.6.3";
+  version = "3.6.4";
   pname = "scala-next";
   src = fetchurl {
     inherit (oldAttrs.src) url;
-    hash = "sha256-I+PYPSRLS8Q0SJ/BEAoFwB7EcFERZpN5pGcD5cGwlNU=";
+    hash = "sha256-I8Jpq/aelCJyAZzvNq5/QbfdD0Mk5mPuzTDxVdkIxKU=";
   };
 })
