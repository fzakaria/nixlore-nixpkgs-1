From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vivid: correct meta.maintainer
Date: Mon, 02 Jun 2025 00:51:51 +0000
Message-ID: <413092.patch.0fc2ab2e0e15@nixpkgs.nixlore.dev>
In-Reply-To: <413092@nixpkgs.nixlore.dev>
References: <413092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413092/commits/0fc2ab2e0e15e6f0917363de28579eb2dd959f35
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.maintainers.blackheaven` does not exist, but the github id matches `lib.maintainers.gdifolco` which corresponds with the author of https://github.com/NixOS/nixpkgs/pull/345656
---
 nixos/modules/programs/vivid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/vivid.nix b/nixos/modules/programs/vivid.nix
index 06c618e23fc1..c0fb5945614a 100644
--- a/nixos/modules/programs/vivid.nix
+++ b/nixos/modules/programs/vivid.nix
@@ -59,5 +59,5 @@ in
     ];
   };
 
-  meta.maintainers = with lib.maintainers; [ blackheaven ];
+  meta.maintainers = with lib.maintainers; [ gdifolco ];
 }
