From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zsh-you-should-use: adopt
Date: Tue, 10 Dec 2024 08:36:13 +0000
Message-ID: <363849.patch.842c83c040f3@nixpkgs.nixlore.dev>
In-Reply-To: <363849@nixpkgs.nixlore.dev>
References: <363849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363849/commits/842c83c040f3620854bc094e7b186965149f19cd
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-you-should-use/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-you-should-use/package.nix b/pkgs/by-name/zs/zsh-you-should-use/package.nix
index b76c2ba06fb4..e39bd39e5275 100644
--- a/pkgs/by-name/zs/zsh-you-should-use/package.nix
+++ b/pkgs/by-name/zs/zsh-you-should-use/package.nix
@@ -22,6 +22,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/MichaelAquilina/zsh-you-should-use";
     license = lib.licenses.gpl3;
     description = "ZSH plugin that reminds you to use existing aliases for commands you just typed";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tomodachi94 ];
   };
 })
