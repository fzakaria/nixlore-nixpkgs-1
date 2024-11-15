From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghq: format with nixfmt-rfc-style
Date: Fri, 15 Nov 2024 18:20:07 +0000
Message-ID: <356244.patch.e80357c95b3c@nixpkgs.nixlore.dev>
In-Reply-To: <356244@nixpkgs.nixlore.dev>
References: <356244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356244/commits/e80357c95b3cfb7647774e9b883eed58449a7f47
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghq/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
index 11e328d549bd..a096a25db3e7 100644
--- a/pkgs/by-name/gh/ghq/package.nix
+++ b/pkgs/by-name/gh/ghq/package.nix
@@ -1,4 +1,11 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, nix-update-script, ghq }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  nix-update-script,
+  ghq,
+}:
 
 buildGoModule rec {
   pname = "ghq";
