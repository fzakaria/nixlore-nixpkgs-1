From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typst-live: nixfmt
Date: Wed, 30 Oct 2024 22:28:11 +0000
Message-ID: <352475.patch.11d7d33ef05b@nixpkgs.nixlore.dev>
In-Reply-To: <352475@nixpkgs.nixlore.dev>
References: <352475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352475/commits/11d7d33ef05b4c7c66cce78130ae49ac2c83e6e1
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst-live/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ty/typst-live/package.nix b/pkgs/by-name/ty/typst-live/package.nix
index e659a1c3b2c0..f38ba0db7f1c 100644
--- a/pkgs/by-name/ty/typst-live/package.nix
+++ b/pkgs/by-name/ty/typst-live/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, rustPlatform
-, fetchCrate
-, stdenv
-, darwin
-, makeWrapper
-, typst
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  stdenv,
+  darwin,
+  makeWrapper,
+  typst,
 }:
 
 rustPlatform.buildRustPackage rec {
