From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] deck: nixfmt
Date: Sat, 28 Sep 2024 13:22:50 +0000
Message-ID: <345095.patch.ab450e0fd3cf@nixpkgs.nixlore.dev>
In-Reply-To: <345095@nixpkgs.nixlore.dev>
References: <345095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345095/commits/ab450e0fd3cfddcbcce092d56d73fefb6816538d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index c1cdcf6f7070..9abb882c9bf3 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -1,4 +1,9 @@
-{ buildGoModule, lib, installShellFiles, fetchFromGitHub }:
+{
+  buildGoModule,
+  lib,
+  installShellFiles,
+  fetchFromGitHub,
+}:
 
 buildGoModule rec {
   pname = "deck";
