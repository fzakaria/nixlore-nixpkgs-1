From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unbook: format with nixfmt-rfc-style
Date: Sat, 14 Sep 2024 04:14:45 +0000
Message-ID: <341741.patch.12ab22bbb28a@nixpkgs.nixlore.dev>
In-Reply-To: <341741@nixpkgs.nixlore.dev>
References: <341741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341741/commits/12ab22bbb28a43381570b63a0c2494059158b6c1
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unbook/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/un/unbook/package.nix b/pkgs/by-name/un/unbook/package.nix
index 28c73451a18d..a0ecd35f5e41 100644
--- a/pkgs/by-name/un/unbook/package.nix
+++ b/pkgs/by-name/un/unbook/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, makeWrapper
-, calibre
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  calibre,
 }:
 
 rustPlatform.buildRustPackage rec {
