From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ineffassign: nixfmt
Date: Tue, 22 Oct 2024 03:55:00 +0000
Message-ID: <350398.patch.68b21a7c3b8d@nixpkgs.nixlore.dev>
In-Reply-To: <350398@nixpkgs.nixlore.dev>
References: <350398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350398/commits/68b21a7c3b8de118ad4ca8d9e2fef15ca214dba8
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/ineffassign/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/ineffassign/package.nix b/pkgs/by-name/in/ineffassign/package.nix
index 0febc4db51e7..5d61f34664c5 100644
--- a/pkgs/by-name/in/ineffassign/package.nix
+++ b/pkgs/by-name/in/ineffassign/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, go
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  go,
 }:
 
 buildGoModule rec {
