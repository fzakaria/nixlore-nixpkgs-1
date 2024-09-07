From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] aws-*: don't auto update
Date: Sat, 07 Sep 2024 19:58:01 +0000
Message-ID: <340368.patch.83c4a9c338d8@nixpkgs.nixlore.dev>
In-Reply-To: <340368@nixpkgs.nixlore.dev>
References: <340368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340368/commits/83c4a9c338d8a972291737306848ab5628fd8515
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These should all be updated at the same time
---
 pkgs/by-name/aw/aws-c-auth/package.nix             | 1 +
 pkgs/by-name/aw/aws-c-common/package.nix           | 1 +
 pkgs/by-name/aw/aws-c-compression/package.nix      | 1 +
 pkgs/by-name/aw/aws-c-event-stream/package.nix     | 1 +
 pkgs/by-name/aw/aws-c-http/package.nix             | 1 +
 pkgs/by-name/aw/aws-c-mqtt/package.nix             | 1 +
 pkgs/by-name/aw/aws-c-s3/package.nix               | 1 +
 pkgs/by-name/aw/aws-c-sdkutils/package.nix         | 1 +
 pkgs/by-name/aw/aws-checksums/package.nix          | 1 +
 pkgs/by-name/aw/aws-crt-cpp/package.nix            | 1 +
 pkgs/development/libraries/aws-c-cal/default.nix   | 1 +
 pkgs/development/libraries/aws-c-io/default.nix    | 1 +
 pkgs/development/libraries/aws-sdk-cpp/default.nix | 1 +
 13 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/aw/aws-c-auth/package.nix b/pkgs/by-name/aw/aws-c-auth/package.nix
index af5d3b284a7e..3fd269cb45c0 100644
--- a/pkgs/by-name/aw/aws-c-auth/package.nix
+++ b/pkgs/by-name/aw/aws-c-auth/package.nix
@@ -14,6 +14,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-auth";
+  # nixpkgs-update: no auto update
   version = "0.8.0";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/aw/aws-c-common/package.nix b/pkgs/by-name/aw/aws-c-common/package.nix
index e7acedac2c5a..c6210a1ea5a9 100644
--- a/pkgs/by-name/aw/aws-c-common/package.nix
+++ b/pkgs/by-name/aw/aws-c-common/package.nix
@@ -7,6 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-common";
+  # nixpkgs-update: no auto update
   version = "0.10.3";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/aw/aws-c-compression/package.nix b/pkgs/by-name/aw/aws-c-compression/package.nix
index a759d24f2c6f..a63c41e26bda 100644
--- a/pkgs/by-name/aw/aws-c-compression/package.nix
+++ b/pkgs/by-name/aw/aws-c-compression/package.nix
@@ -7,6 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-compression";
+  # nixpkgs-update: no auto update
   version = "0.3.0";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/aw/aws-c-event-stream/package.nix b/pkgs/by-name/aw/aws-c-event-stream/package.nix
index d346ab99bd6b..2296f36efbeb 100644
--- a/pkgs/by-name/aw/aws-c-event-stream/package.nix
+++ b/pkgs/by-name/aw/aws-c-event-stream/package.nix
@@ -2,6 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-event-stream";
+  # nixpkgs-update: no auto update
   version = "0.5.0";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/aw/aws-c-http/package.nix b/pkgs/by-name/aw/aws-c-http/package.nix
index 84d9821070c4..f02e2660cf40 100644
--- a/pkgs/by-name/aw/aws-c-http/package.nix
+++ b/pkgs/by-name/aw/aws-c-http/package.nix
@@ -11,6 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-http";
+  # nixpkgs-update: no auto update
   version = "0.9.2";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/aw/aws-c-mqtt/package.nix b/pkgs/by-name/aw/aws-c-mqtt/package.nix
index a3a53bedd5ea..cf1c5757b5e5 100644
--- a/pkgs/by-name/aw/aws-c-mqtt/package.nix
+++ b/pkgs/by-name/aw/aws-c-mqtt/package.nix
@@ -13,6 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-mqtt";
+  # nixpkgs-update: no auto update
   version = "0.11.0";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/aw/aws-c-s3/package.nix b/pkgs/by-name/aw/aws-c-s3/package.nix
index ecd126953f0b..07ca2d4a5051 100644
--- a/pkgs/by-name/aw/aws-c-s3/package.nix
+++ b/pkgs/by-name/aw/aws-c-s3/package.nix
@@ -14,6 +14,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-s3";
+  # nixpkgs-update: no auto update
   version = "0.7.1";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/aw/aws-c-sdkutils/package.nix b/pkgs/by-name/aw/aws-c-sdkutils/package.nix
index a69ac843dac4..e7efa2e6a46b 100644
--- a/pkgs/by-name/aw/aws-c-sdkutils/package.nix
+++ b/pkgs/by-name/aw/aws-c-sdkutils/package.nix
@@ -7,6 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-sdkutils";
+  # nixpkgs-update: no auto update
   version = "0.2.1";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/aw/aws-checksums/package.nix b/pkgs/by-name/aw/aws-checksums/package.nix
index 079b4a7c6951..5a3df8c832fc 100644
--- a/pkgs/by-name/aw/aws-checksums/package.nix
+++ b/pkgs/by-name/aw/aws-checksums/package.nix
@@ -2,6 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-checksums";
+  # nixpkgs-update: no auto update
   version = "0.2.2";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/aw/aws-crt-cpp/package.nix b/pkgs/by-name/aw/aws-crt-cpp/package.nix
index 30b3c6cf7068..19c682e28216 100644
--- a/pkgs/by-name/aw/aws-crt-cpp/package.nix
+++ b/pkgs/by-name/aw/aws-crt-cpp/package.nix
@@ -17,6 +17,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-crt-cpp";
+  # nixpkgs-update: no auto update
   version = "0.29.4";
 
   outputs = [ "out" "dev" ];
diff --git a/pkgs/development/libraries/aws-c-cal/default.nix b/pkgs/development/libraries/aws-c-cal/default.nix
index fb7fc1c981e8..f8df96571764 100644
--- a/pkgs/development/libraries/aws-c-cal/default.nix
+++ b/pkgs/development/libraries/aws-c-cal/default.nix
@@ -2,6 +2,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-cal";
+  # nixpkgs-update: no auto update
   version = "0.8.0";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/libraries/aws-c-io/default.nix b/pkgs/development/libraries/aws-c-io/default.nix
index a88d47329f20..b8825e88dbb9 100644
--- a/pkgs/development/libraries/aws-c-io/default.nix
+++ b/pkgs/development/libraries/aws-c-io/default.nix
@@ -2,6 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-io";
+  # nixpkgs-update: no auto update
   version = "0.15.3";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
index 9cf58415ab27..15e0e1127c9c 100644
--- a/pkgs/development/libraries/aws-sdk-cpp/default.nix
+++ b/pkgs/development/libraries/aws-sdk-cpp/default.nix
@@ -27,6 +27,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "aws-sdk-cpp";
+  # nixpkgs-update: no auto update
   version = "1.11.448";
 
   src = fetchFromGitHub {
