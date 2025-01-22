From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Update pkgs/by-name/tt/ttymer/package.nix
Date: Wed, 22 Jan 2025 20:21:43 +0000
Message-ID: <375920.patch.7e4a5561a590@nixpkgs.nixlore.dev>
In-Reply-To: <375920@nixpkgs.nixlore.dev>
References: <375920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375920/commits/7e4a5561a590303e85a81d8d386ddf2992a5a149
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/tt/ttymer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tt/ttymer/package.nix b/pkgs/by-name/tt/ttymer/package.nix
index 75f10097f23e..6bede2259386 100644
--- a/pkgs/by-name/tt/ttymer/package.nix
+++ b/pkgs/by-name/tt/ttymer/package.nix
@@ -24,5 +24,6 @@ buildGoModule rec {
     changelog = "https://github.com/darwincereska/ttymer/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ darwincereska ];
+    mainProgram = "ttymer";
   };
 }
