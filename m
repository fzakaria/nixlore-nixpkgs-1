From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.32-16833-981a1c56f -> 0.0.32-16857-1c16ada67
Date: Fri, 23 Aug 2024 14:29:38 +0000
Message-ID: <336791.patch.8e80b3309299@nixpkgs.nixlore.dev>
In-Reply-To: <336791@nixpkgs.nixlore.dev>
References: <336791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336791/commits/8e80b3309299cfd156750729206eb406d4cedc15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index a485423ad1fb..952ef7386568 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -33,10 +33,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "16833-981a1c56f";
-  rpcs3Version = "0.0.32-16833-981a1c56f";
-  rpcs3Revision = "981a1c56fbfb6056e5496bba9b8678a9dc755405";
-  rpcs3Hash = "sha256-yRJ7RBRWm/HcdT/lw4t5AElsxujxFk0bA/keURCyQac=";
+  rpcs3GitVersion = "16857-1c16ada67";
+  rpcs3Version = "0.0.32-16857-1c16ada67";
+  rpcs3Revision = "1c16ada670bb396e98b33ec4510c1b3efb534724";
+  rpcs3Hash = "sha256-uEk7svLCE/jsiyg6NnINZcqltE8QS9gXOEXpWZfbDF8=";
 
   inherit (qt6Packages) qtbase qtmultimedia wrapQtAppsHook qtwayland;
 in
