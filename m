From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/ko/kopia/package.nix
Date: Fri, 29 Nov 2024 20:14:12 +0000
Message-ID: <360216.patch.c2ef9474675e@nixpkgs.nixlore.dev>
In-Reply-To: <360216@nixpkgs.nixlore.dev>
References: <360216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360216/commits/c2ef9474675e8d73c975ea49906d0c10cd957066
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kopia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix
index 6398bc27a2c2..89c9ea65e0a0 100644
--- a/pkgs/by-name/ko/kopia/package.nix
+++ b/pkgs/by-name/ko/kopia/package.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, gitUpdater, installShellFiles, testers, kopia }:
+{ lib, buildGoModule, fetchFromGitHub, gitUpdater, installShellFiles, stdenv, testers, kopia }:
 
 buildGoModule rec {
   pname = "kopia";
