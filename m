From: =?utf-8?q?Martin_L=C3=B6per?= <martin.loeper@nesto-software.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refactor: revert formatting
Date: Sat, 11 Jan 2025 20:41:59 +0000
Message-ID: <373029.patch.341b664232ea@nixpkgs.nixlore.dev>
In-Reply-To: <373029@nixpkgs.nixlore.dev>
References: <373029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373029/commits/341b664232ea9e8253f960a3c3f6ad8806aa31a9
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-slim/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/docker-slim/package.nix b/pkgs/by-name/do/docker-slim/package.nix
index d094609f06f4..b0e24cdf81f7 100644
--- a/pkgs/by-name/do/docker-slim/package.nix
+++ b/pkgs/by-name/do/docker-slim/package.nix
@@ -1,8 +1,8 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, makeBinaryWrapper
-,
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeBinaryWrapper,
 }:
 
 buildGoModule rec {
