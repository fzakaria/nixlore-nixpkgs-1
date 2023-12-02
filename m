From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/40] iproute2: format with nixpkgs-fmt
Date: Sat, 02 Dec 2023 01:52:23 +0000
Message-ID: <271568.patch.6c80df634214@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/6c80df6342141026206a6117d8c959e855fad01d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/iproute/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
index a86af7e6db26..c34125ac2ae0 100644
--- a/pkgs/os-specific/linux/iproute/default.nix
+++ b/pkgs/os-specific/linux/iproute/default.nix
@@ -1,6 +1,14 @@
-{ lib, stdenv, fetchurl
-, buildPackages, bison, flex, pkg-config
-, db, iptables, libelf, libmnl
+{ lib
+, stdenv
+, fetchurl
+, buildPackages
+, bison
+, flex
+, pkg-config
+, db
+, iptables
+, libelf
+, libmnl
 , gitUpdater
 }:
 
