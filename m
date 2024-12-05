From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kopia: enable doCheck
Date: Thu, 05 Dec 2024 17:47:48 +0000
Message-ID: <362137.patch.7f9b799ebfbc@nixpkgs.nixlore.dev>
In-Reply-To: <362137@nixpkgs.nixlore.dev>
References: <362137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362137/commits/7f9b799ebfbca75a6b128b4bd5670036ce222c67
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag has been disabled since cea7cd902eb4cd87f0b8eac9ee08f6cd8b92635f

(cherry picked from commit 5e08416193d569e5a59607fe83d62d0f45c921eb)
---
 pkgs/by-name/ko/kopia/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix
index 35dfc707474f..3dbafcde8c1b 100644
--- a/pkgs/by-name/ko/kopia/package.nix
+++ b/pkgs/by-name/ko/kopia/package.nix
@@ -13,8 +13,6 @@ buildGoModule rec {
 
   vendorHash = "sha256-/NMp64JeCQjCcEYkE6lYzu/E+irTcwkmDCJhB04ALFY=";
 
-  doCheck = false;
-
   subPackages = [ "." ];
 
   ldflags = [
