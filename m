From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud31Packages.apps.recognize: add hash for nextcloud 31
Date: Thu, 27 Mar 2025 17:35:28 +0000
Message-ID: <393782.patch.a585040155a6@nixpkgs.nixlore.dev>
In-Reply-To: <393782@nixpkgs.nixlore.dev>
References: <393782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393782/commits/a585040155a6710da6d30d5f7f6a8e6564ee144d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efda6243f5f9213e97b09b608e07624215b68fd5)
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 2e0a45ca4dd2..d42a6a9f0072 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -16,6 +16,11 @@
 }:
 let
   latestVersionForNc = {
+    "31" = {
+      version = "9.0.0";
+      appHash = "sha256-hhHWCzaSfV41Ysuq4WXjy63mflgEsb2qdGapHE8fuA8=";
+      modelHash = "sha256-WzK9StICup/YuRcuM575DiPYHsvXGt9CRrAoBVGbXHI=";
+    };
     "30" = {
       version = "8.2.0";
       appHash = "sha256-CAORqBdxNQ0x+xIVY2zI07jvsKHaa7eH0jpVuP0eSW4=";
