From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/lua-modules/aliases.nix
Date: Sat, 16 Dec 2023 16:27:34 +0000
Message-ID: <274757.patch.e6ad0c394a07@nixpkgs.nixlore.dev>
In-Reply-To: <274757@nixpkgs.nixlore.dev>
References: <274757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274757/commits/e6ad0c394a079eab2a74f1b73e99ebece54ec0e5
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marc Jakobi <mrcjkb89@outlook.com>
---
 pkgs/development/lua-modules/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/aliases.nix b/pkgs/development/lua-modules/aliases.nix
index d5d67c237d6a..0b31689baf5f 100644
--- a/pkgs/development/lua-modules/aliases.nix
+++ b/pkgs/development/lua-modules/aliases.nix
@@ -41,5 +41,5 @@ in
 mapAliases {
   lpty = throw "lpy was removed because broken and unmaintained "; # added 2023-10-14
   cyrussasl = throw "cyrussasl was removed because broken and unmaintained "; # added 2023-10-18
-  nlua-nvim = throw "nlua-nvim is deprecated, use neodev-nvim instead"; # added 2023-12-16
+  nlua-nvim = throw "nlua-nvim was removed, use neodev-nvim instead"; # added 2023-12-16
 }
