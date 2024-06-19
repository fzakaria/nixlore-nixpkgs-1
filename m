From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Wed, 19 Jun 2024 02:09:17 +0000
Message-ID: <320916.patch.fb7052db4594@nixpkgs.nixlore.dev>
In-Reply-To: <320916@nixpkgs.nixlore.dev>
References: <320916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320916/commits/fb7052db459434218703699db332dfd7028ea2e3
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/hy/hydra-menu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hydra-menu/package.nix b/pkgs/by-name/hy/hydra-menu/package.nix
index e1b72a11ace8..e1228f26f93d 100644
--- a/pkgs/by-name/hy/hydra-menu/package.nix
+++ b/pkgs/by-name/hy/hydra-menu/package.nix
@@ -1,4 +1,5 @@
 { stdenv, lib, fetchFromGitHub }:
+
 stdenv.mkDerivation rec {
   name = "hydra-menu";
   version = "0-unstable-2024-06-18";
