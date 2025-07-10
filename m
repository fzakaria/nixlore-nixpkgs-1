From: "quasigod" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netexec: use python 3.12
Date: Thu, 10 Jul 2025 22:45:37 +0000
Message-ID: <424176.patch.bebb6c2d4a0a@nixpkgs.nixlore.dev>
In-Reply-To: <424176@nixpkgs.nixlore.dev>
References: <424176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424176/commits/bebb6c2d4a0a00b248e3ff5c8228541e1a1a465d
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netexec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
index 747103618c22..4cdb4e13e0ce 100644
--- a/pkgs/by-name/ne/netexec/package.nix
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -2,11 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  python3,
+  python312,
   writableTmpDirAsHomeHook,
 }:
 let
-  python = python3.override {
+  python = python312.override {
     self = python;
     packageOverrides = self: super: {
       impacket = super.impacket.overridePythonAttrs {
