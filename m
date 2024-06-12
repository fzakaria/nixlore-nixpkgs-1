From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] newsflash: use strictDeps
Date: Wed, 12 Jun 2024 19:03:36 +0000
Message-ID: <319363.patch.e9c9f4214121@nixpkgs.nixlore.dev>
In-Reply-To: <319363@nixpkgs.nixlore.dev>
References: <319363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319363/commits/e9c9f4214121156f47e4303ecb130c91958c39d7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a92a38b08e745d9ac34b44a99f9fb1f745b92ab3)
---
 pkgs/applications/networking/feedreaders/newsflash/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
index aef57ef0e5e0..a89b775cc5b6 100644
--- a/pkgs/applications/networking/feedreaders/newsflash/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsflash/default.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs build-aux/cargo.sh
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
