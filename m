From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appium-inspector: use electron_36
Date: Mon, 30 Jun 2025 10:57:54 +0000
Message-ID: <421214.patch.ec6625e7afb7@nixpkgs.nixlore.dev>
In-Reply-To: <421214@nixpkgs.nixlore.dev>
References: <421214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421214/commits/ec6625e7afb7c89651f7348781901d6a45e861ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 310dda67329a0a09c4a7b419de6222fa826a06ee)
---
 pkgs/by-name/ap/appium-inspector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
index ad157375150f..c8df903297b5 100644
--- a/pkgs/by-name/ap/appium-inspector/package.nix
+++ b/pkgs/by-name/ap/appium-inspector/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   copyDesktopItems,
-  electron_34,
+  electron_36,
   fetchFromGitHub,
   makeDesktopItem,
   makeWrapper,
@@ -10,7 +10,7 @@
 }:
 
 let
-  electron = electron_34;
+  electron = electron_36;
   version = "2025.3.1";
 in
 
