From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libretrack: pin in flutterPackages-source.v3_29
Date: Wed, 21 May 2025 05:14:43 +0000
Message-ID: <409286.patch.b041c5c2aa08@nixpkgs.nixlore.dev>
In-Reply-To: <409286@nixpkgs.nixlore.dev>
References: <409286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409286/commits/b041c5c2aa081ae256269af9d9d74556f1857860
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
