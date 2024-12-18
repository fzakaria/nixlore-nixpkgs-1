From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84Extensions.swoole: remove broken
Date: Wed, 18 Dec 2024 10:31:44 +0000
Message-ID: <366115.patch.04e3994c9c07@nixpkgs.nixlore.dev>
In-Reply-To: <366115@nixpkgs.nixlore.dev>
References: <366115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366115/commits/04e3994c9c07242e03ae9d62ef6e345348637fd0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version 6.0.0+ is compatible with php 8.4+

(cherry picked from commit e9a4448adb5f3630349a385cda659a4e7debaa12)
---
 pkgs/development/php-packages/swoole/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/php-packages/swoole/default.nix b/pkgs/development/php-packages/swoole/default.nix
index a6094ffb2c71..b821906095c7 100644
--- a/pkgs/development/php-packages/swoole/default.nix
+++ b/pkgs/development/php-packages/swoole/default.nix
@@ -33,6 +33,5 @@ buildPecl {
     homepage = "https://www.swoole.com";
     license = lib.licenses.asl20;
     maintainers = lib.teams.php.members;
-    broken = lib.versionAtLeast php.version "8.4";
   };
 }
