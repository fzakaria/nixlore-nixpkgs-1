From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/by-name/tt/ttymer/package.nix
Date: Wed, 22 Jan 2025 20:21:40 +0000
Message-ID: <375920.patch.ba94384e8b94@nixpkgs.nixlore.dev>
In-Reply-To: <375920@nixpkgs.nixlore.dev>
References: <375920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375920/commits/ba94384e8b94d49ba5b431cf2cacabf9ab039786
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/tt/ttymer/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tt/ttymer/package.nix b/pkgs/by-name/tt/ttymer/package.nix
index 6fc32fb60b2e..68213d8acd95 100644
--- a/pkgs/by-name/tt/ttymer/package.nix
+++ b/pkgs/by-name/tt/ttymer/package.nix
@@ -12,7 +12,6 @@ buildGoModule rec {
     repo = "ttymer";
     tag = "v${version}";
     hash = "sha256-a3+TAGBz1br2TCu9FxtUN4G3H84NZwwV/fFg5/HbJ2k=";
-
   };
 
   vendorHash = null;
