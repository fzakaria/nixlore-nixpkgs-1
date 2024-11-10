From: "Nevil Seong" <nevil.seong@buzzvil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unison-fsmonitor: fmt
Date: Sun, 10 Nov 2024 03:47:15 +0000
Message-ID: <354907.patch.1fb1e7007354@nixpkgs.nixlore.dev>
In-Reply-To: <354907@nixpkgs.nixlore.dev>
References: <354907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354907/commits/1fb1e7007354afec3040651d210e8ba2ca81eccf
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unison-fsmonitor/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/un/unison-fsmonitor/package.nix b/pkgs/by-name/un/unison-fsmonitor/package.nix
index e06991bad84a..c52fe1e6aad6 100644
--- a/pkgs/by-name/un/unison-fsmonitor/package.nix
+++ b/pkgs/by-name/un/unison-fsmonitor/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, darwin
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
