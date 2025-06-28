From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] modules/sway: maintainers: drop colemickens
Date: Sat, 28 Jun 2025 04:05:06 +0000
Message-ID: <420686.patch.3508c26a60b9@nixpkgs.nixlore.dev>
In-Reply-To: <420686@nixpkgs.nixlore.dev>
References: <420686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420686/commits/3508c26a60b954ae2ae52ee1a3c4b3de3a3692c8
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/sway.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 6e282ce6b672..8eaacad1ad68 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -207,6 +207,5 @@ in
 
   meta.maintainers = with lib.maintainers; [
     primeos
-    colemickens
   ];
 }
