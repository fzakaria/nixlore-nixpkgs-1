From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] firefox-bin: add linux-aarch64 to mozillaPlatforms
Date: Thu, 20 Mar 2025 15:15:23 +0000
Message-ID: <391586.patch.c73fcd38dda7@nixpkgs.nixlore.dev>
In-Reply-To: <391586@nixpkgs.nixlore.dev>
References: <391586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391586/commits/c73fcd38dda7dca1215dada9d8cb00578cb520b2
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b617fcc72effb78b42278845a4c3a7957495a7e)
---
 pkgs/applications/networking/browsers/firefox-bin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 81abbb268397..6f7900e78417 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -31,6 +31,7 @@ let
   mozillaPlatforms = {
     i686-linux = "linux-i686";
     x86_64-linux = "linux-x86_64";
+    aarch64-linux = "linux-aarch64";
   };
 
   arch = mozillaPlatforms.${stdenv.hostPlatform.system};
