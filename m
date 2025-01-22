From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update pkgs/by-name/tt/ttymer/package.nix
Date: Wed, 22 Jan 2025 20:21:42 +0000
Message-ID: <375920.patch.d970a89ddc0f@nixpkgs.nixlore.dev>
In-Reply-To: <375920@nixpkgs.nixlore.dev>
References: <375920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375920/commits/d970a89ddc0fbe1425c764c03b33c951860fa99e
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/tt/ttymer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tt/ttymer/package.nix b/pkgs/by-name/tt/ttymer/package.nix
index a7067d1f7c4f..75f10097f23e 100644
--- a/pkgs/by-name/tt/ttymer/package.nix
+++ b/pkgs/by-name/tt/ttymer/package.nix
@@ -16,6 +16,8 @@ buildGoModule rec {
 
   vendorHash = null;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Simple command line timer for linux written in go";
     homepage = "https://github.com/darwincereska/ttymer";
