From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php82: 8.2.15 -> 8.2.16
Date: Thu, 15 Feb 2024 22:31:27 +0000
Message-ID: <289154.patch.ff7ce308078d@nixpkgs.nixlore.dev>
In-Reply-To: <289154@nixpkgs.nixlore.dev>
References: <289154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289154/commits/ff7ce308078d76e37addb5f7316cf42a5fd369a1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/php/php-src/compare/php-8.2.15..php-8.2.16
Changelog: https://github.com/php/php-src/blob/abf6a8a89d2130b28978abd6fe60da020ae8c967/NEWS#L3
(cherry picked from commit 728d5991d9b09effef73072e4d37cda7e05837ad)
---
 pkgs/development/interpreters/php/8.2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.2.nix b/pkgs/development/interpreters/php/8.2.nix
index 2d2a705c30e5..d97170bae7a6 100644
--- a/pkgs/development/interpreters/php/8.2.nix
+++ b/pkgs/development/interpreters/php/8.2.nix
@@ -2,8 +2,8 @@
 
 let
   base = callPackage ./generic.nix (_args // {
-    version = "8.2.15";
-    hash = "sha256-UMPiILeqY6hXFiM8kC60TMCkZn7QuDNXIq4jkbE1Xno=";
+    version = "8.2.16";
+    hash = "sha256-JljBuJNatrU6fyCTVGAnYasHBm5mkgvEcriBX9G0P3E=";
   });
 in
 base.withExtensions ({ all, ... }: with all; ([
