From: "bwkam" <userdev987@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haxe: add bwkam to maintainers
Date: Sun, 04 Aug 2024 16:04:27 +0000
Message-ID: <332277.patch.e3114589043b@nixpkgs.nixlore.dev>
In-Reply-To: <332277@nixpkgs.nixlore.dev>
References: <332277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332277/commits/e3114589043b4efd0a92a4f5907f441e73a50958
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/haxe/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
index 55cb0bc770f8..afd610110ba8 100644
--- a/pkgs/development/compilers/haxe/default.nix
+++ b/pkgs/development/compilers/haxe/default.nix
@@ -147,6 +147,7 @@ let
           maintainers.marcweber
           maintainers.locallycompact
           maintainers.logo
+          maintainers.bwkam
         ];
         platforms = platforms.linux ++ platforms.darwin;
       };
