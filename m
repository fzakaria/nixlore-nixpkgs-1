From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexget: add libtorrent dependency
Date: Sat, 22 Mar 2025 01:57:01 +0000
Message-ID: <391999.patch.0d5b3c203836@nixpkgs.nixlore.dev>
In-Reply-To: <391999@nixpkgs.nixlore.dev>
References: <391999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391999/commits/0d5b3c2038367de79acbe476bdf2d076f91fe73d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed by the convert_magnet plugin.
---
 pkgs/by-name/fl/flexget/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
index f1569d4096fe..a6f529fc58f8 100644
--- a/pkgs/by-name/fl/flexget/package.nix
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -71,6 +71,7 @@ python3Packages.buildPythonApplication rec {
     cloudscraper
     python-telegram-bot
     boto3
+    libtorrent-rasterbar
   ];
 
   pythonImportsCheck = [
