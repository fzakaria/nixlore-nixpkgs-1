From: "Alexei" <alexei_sylver1@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update yandex-browser/package.nix
Date: Mon, 11 Nov 2024 13:00:41 +0000
Message-ID: <355201.patch.e21c119d9925@nixpkgs.nixlore.dev>
In-Reply-To: <355201@nixpkgs.nixlore.dev>
References: <355201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355201/commits/e21c119d9925d3f04b30b7c051229cc6b825a6d6
X-GitHub-Login: AlexeiKharchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know tool to calculate hash
---
 pkgs/by-name/ya/yandex-browser/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-browser/package.nix b/pkgs/by-name/ya/yandex-browser/package.nix
index 21469edcbca9..69815d9b16e7 100644
--- a/pkgs/by-name/ya/yandex-browser/package.nix
+++ b/pkgs/by-name/ya/yandex-browser/package.nix
@@ -54,15 +54,15 @@
 
 let
   version = {
-    corporate = "24.7.1.1195-1";
-    beta = "24.7.1.1124-1";
-    stable = "24.7.1.1120-1";
+    corporate = "24.7.6.1016-1";
+    beta = "24.10.2.722-1";
+    stable = "24.10.2.723-1";
   }.${edition};
 
   hash = {
-    corporate = "sha256-HPEUeIZl9nRhMzrMv4MzIOnbF8mJ789vCtTWf9TcCH4=";
-    beta = "sha256-vcX/9MWqeUd/YlczHivcL6+TignE8Nk6rO5DaCjf2SQ=";
-    stable = "sha256-wrYPQ8WrttF/tlafA0+e3eDZMq9SFmLk5NOIeHQr14U=";
+    corporate = "";
+    beta = "";
+    stable = "";
   }.${edition};
 
   app = {
