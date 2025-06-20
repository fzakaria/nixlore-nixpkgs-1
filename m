From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libretrack: pin in flutterPackages-source.v3_29
Date: Fri, 20 Jun 2025 17:20:09 +0000
Message-ID: <418484.patch.9a91909c8ad2@nixpkgs.nixlore.dev>
In-Reply-To: <418484@nixpkgs.nixlore.dev>
References: <418484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418484/commits/9a91909c8ad2e4b23868ab4248d213af154e7407
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b041c5c2aa081ae256269af9d9d74556f1857860)
---
 pkgs/by-name/li/libretrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretrack/package.nix b/pkgs/by-name/li/libretrack/package.nix
index 0d238702d7ec..a2e37af40362 100644
--- a/pkgs/by-name/li/libretrack/package.nix
+++ b/pkgs/by-name/li/libretrack/package.nix
@@ -5,7 +5,7 @@
   libappindicator,
 }:
 
-flutterPackages-source.stable.buildFlutterApplication rec {
+flutterPackages-source.v3_29.buildFlutterApplication rec {
   pname = "libretrack";
   version = "1.7.0";
 
