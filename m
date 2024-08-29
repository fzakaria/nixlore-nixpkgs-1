From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.32-16857-1c16ada67 -> 0.0.32-16875-3b36df48e
Date: Thu, 29 Aug 2024 09:58:34 +0000
Message-ID: <338148.patch.2d1d10b25963@nixpkgs.nixlore.dev>
In-Reply-To: <338148@nixpkgs.nixlore.dev>
References: <338148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338148/commits/2d1d10b25963541ad9b5111663b639c98c801e1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 952ef7386568..9a73b6720aac 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -33,10 +33,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "16857-1c16ada67";
-  rpcs3Version = "0.0.32-16857-1c16ada67";
-  rpcs3Revision = "1c16ada670bb396e98b33ec4510c1b3efb534724";
-  rpcs3Hash = "sha256-uEk7svLCE/jsiyg6NnINZcqltE8QS9gXOEXpWZfbDF8=";
+  rpcs3GitVersion = "16875-3b36df48e";
+  rpcs3Version = "0.0.32-16875-3b36df48e";
+  rpcs3Revision = "3b36df48e9682f257d4eb4151b7b7c390f952858";
+  rpcs3Hash = "sha256-rGRMIbLwUYTC11ErJMYreinZbckIwxGJ9WXdySQ9j28=";
 
   inherit (qt6Packages) qtbase qtmultimedia wrapQtAppsHook qtwayland;
 in
