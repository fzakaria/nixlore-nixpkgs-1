From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hareThirdParty.hare-toml: 0.1.0-unstable-2023-12-27 -> 0.1.0
Date: Wed, 07 Feb 2024 00:56:09 +0000
Message-ID: <286854.patch.72a6cb9afe19@nixpkgs.nixlore.dev>
In-Reply-To: <286854@nixpkgs.nixlore.dev>
References: <286854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286854/commits/72a6cb9afe192e7520f958f685bb924edb8b8577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-toml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/hare-third-party/hare-toml/default.nix b/pkgs/development/hare-third-party/hare-toml/default.nix
index 39a387605652..7aa8c2062ac4 100644
--- a/pkgs/development/hare-third-party/hare-toml/default.nix
+++ b/pkgs/development/hare-third-party/hare-toml/default.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-toml";
-  version = "0.1.0-unstable-2023-12-27";
+  version = "0.1.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
