From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] gpredict: add pandapip1 to maintainers
Date: Mon, 28 Apr 2025 17:24:09 +0000
Message-ID: <402581.patch.d474f7f65d61@nixpkgs.nixlore.dev>
In-Reply-To: <402581@nixpkgs.nixlore.dev>
References: <402581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402581/commits/d474f7f65d6172c7f6a594545f45b942652a73d6
X-GitHub-Login: nani8ot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9c0cf14f68c50dccc76baba9874f23079d728c9)
---
 pkgs/by-name/gp/gpredict/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gp/gpredict/package.nix b/pkgs/by-name/gp/gpredict/package.nix
index 608bd4c3f844..0dba091035a7 100644
--- a/pkgs/by-name/gp/gpredict/package.nix
+++ b/pkgs/by-name/gp/gpredict/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       markuskowa
       cmcdragonkai
+      pandapip1
     ];
   };
 })
