From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update pkgs/by-name/tt/ttymer/package.nix
Date: Wed, 22 Jan 2025 20:21:41 +0000
Message-ID: <375920.patch.49b12fc67f5f@nixpkgs.nixlore.dev>
In-Reply-To: <375920@nixpkgs.nixlore.dev>
References: <375920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375920/commits/49b12fc67f5ffc6cb8d6a65417d52cd06bc6a5fc
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/tt/ttymer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tt/ttymer/package.nix b/pkgs/by-name/tt/ttymer/package.nix
index 68213d8acd95..a7067d1f7c4f 100644
--- a/pkgs/by-name/tt/ttymer/package.nix
+++ b/pkgs/by-name/tt/ttymer/package.nix
@@ -19,6 +19,7 @@ buildGoModule rec {
   meta = {
     description = "Simple command line timer for linux written in go";
     homepage = "https://github.com/darwincereska/ttymer";
+    changelog = "https://github.com/darwincereska/ttymer/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ darwincereska ];
   };
