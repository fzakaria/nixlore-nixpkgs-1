From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncApps.recognize: 6.1.0 -> 6.1.1 and add 9.0.0 for nc31
Date: Mon, 03 Feb 2025 14:26:56 +0000
Message-ID: <379109.patch.85bed79fc57e@nixpkgs.nixlore.dev>
In-Reply-To: <379109@nixpkgs.nixlore.dev>
References: <379109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379109/commits/85bed79fc57e395ee337fb11b49256a7da97428b
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 2e0a45ca4dd2..5bd84a21c4e3 100644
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
@@ -29,9 +34,9 @@ let
     "28" = {
       # Once this version is no longer supported, we can remove the getAppValue replacements below
       # The getAppValueString stuff will need to remain
-      version = "6.1.0";
-      appHash = "sha256-225r2JnDOoURvLmzpmHp/QL6GDx9124/YTywbxH3/rk=";
-      modelHash = "sha256-4mhQM/ajpwjqTb8jSbEIdtSRrWZEOaMZQXAwcfSRQ/M=";
+      version = "6.1.1";
+      appHash = "sha256-pQy262t2kZ7SzciFclgU7BxYc1oSy5B8ycmE/Hq5FyY=";
+      modelHash = "sha256-hJB+1s1UHkw4n4yHeHHD5tNn7fcZNniDnjpyNkc9d3w=";
     };
   };
   currentVersionInfo = latestVersionForNc.${ncVersion};
