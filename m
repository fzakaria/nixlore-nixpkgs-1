From: "Ionut Nechita" <ionut_n2001@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-browser: 24.7.1.1120-1 -> 24.12.4.1055-1
Date: Thu, 13 Feb 2025 08:35:53 +0000
Message-ID: <381681.patch.f1bd48515d36@nixpkgs.nixlore.dev>
In-Reply-To: <381681@nixpkgs.nixlore.dev>
References: <381681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381681/commits/f1bd48515d36438297c8f38d707be4f8de91d1c7
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description:
 - yandex-browser{stable,beta,corporate} is updated to:

     corporate = "24.12.4.1094-1";
     beta = "24.12.4.1056-1";
     stable = "24.12.4.1055-1";

Change-Id: Id36bac063b7ecdf32f8c27f2c92f81aa41d3c86e
Signed-off-by: Ionut Nechita <ionut_n2001@yahoo.com>
---
 pkgs/by-name/ya/yandex-browser/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-browser/package.nix b/pkgs/by-name/ya/yandex-browser/package.nix
index 125a262eb0b6..fd2c6fab3c66 100644
--- a/pkgs/by-name/ya/yandex-browser/package.nix
+++ b/pkgs/by-name/ya/yandex-browser/package.nix
@@ -54,15 +54,15 @@
 
 let
   version = {
-    corporate = "24.7.1.1195-1";
-    beta = "24.7.1.1124-1";
-    stable = "24.7.1.1120-1";
+    corporate = "24.12.4.1094-1";
+    beta = "24.12.4.1056-1";
+    stable = "24.12.4.1055-1";
   }.${edition};
 
   hash = {
-    corporate = "sha256-HPEUeIZl9nRhMzrMv4MzIOnbF8mJ789vCtTWf9TcCH4=";
-    beta = "sha256-vcX/9MWqeUd/YlczHivcL6+TignE8Nk6rO5DaCjf2SQ=";
-    stable = "sha256-wrYPQ8WrttF/tlafA0+e3eDZMq9SFmLk5NOIeHQr14U=";
+    corporate = "sha256-GGbO0TfUiedrNywRRXhEBSfJjJXrizJk0KNG9eam8V4=";
+    beta = "sha256-3I1sMxPH1654k7wMYHWXcQ3dsYH2UPvT2hXIHotaLoQ=";
+    stable = "sha256-rmSf9xS2oSYlhKkhrdKiCC2BgascaKgqkSe8meBkz08=";
   }.${edition};
 
   app = {
