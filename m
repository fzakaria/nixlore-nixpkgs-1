From: "Thr0TT1e" <37178902+Thr0TT1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updating software versions yandex-browser...
Date: Sat, 18 Jan 2025 16:14:57 +0000
Message-ID: <374837.patch.72bbd4f83317@nixpkgs.nixlore.dev>
In-Reply-To: <374837@nixpkgs.nixlore.dev>
References: <374837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374837/commits/72bbd4f83317a07446dd34afa6f11874f0818d59
X-GitHub-Login: Thr0TT1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating software versions.
---
 pkgs/by-name/ya/yandex-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-browser/package.nix b/pkgs/by-name/ya/yandex-browser/package.nix
index 21469edcbca9..0ee140a84daf 100644
--- a/pkgs/by-name/ya/yandex-browser/package.nix
+++ b/pkgs/by-name/ya/yandex-browser/package.nix
@@ -54,9 +54,9 @@
 
 let
   version = {
-    corporate = "24.7.1.1195-1";
-    beta = "24.7.1.1124-1";
-    stable = "24.7.1.1120-1";
+    corporate = "24.10.4.817-1";
+    beta = "24.12.1.704-1";
+    stable = "24.12.1.712-1";
   }.${edition};
 
   hash = {
