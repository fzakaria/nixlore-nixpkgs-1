From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libjaylink: Sort package inputs alphabetically
Date: Mon, 03 Feb 2025 22:11:41 +0000
Message-ID: <379195.patch.331c3d3b1747@nixpkgs.nixlore.dev>
In-Reply-To: <379195@nixpkgs.nixlore.dev>
References: <379195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379195/commits/331c3d3b17476528b2e9f8343c32cef7d5d2fc59
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libjaylink/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
index 594726f6efe1..9c059f067e9c 100644
--- a/pkgs/by-name/li/libjaylink/package.nix
+++ b/pkgs/by-name/li/libjaylink/package.nix
@@ -1,10 +1,10 @@
 {
+  autoreconfHook,
   fetchFromGitLab,
   lib,
-  stdenv,
-  autoreconfHook,
-  pkg-config,
   libusb1,
+  pkg-config,
+  stdenv,
 }:
 
 stdenv.mkDerivation rec {
