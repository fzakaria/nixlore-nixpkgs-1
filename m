From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nebula: add missing `with maintainers`
Date: Fri, 16 Aug 2024 19:17:54 +0000
Message-ID: <335191.patch.99714ac2fc61@nixpkgs.nixlore.dev>
In-Reply-To: <335191@nixpkgs.nixlore.dev>
References: <335191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335191/commits/99714ac2fc613d672ec6b5d201be09bdc0629d70
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index d69af8d16b52..477731f3f5a4 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -270,5 +270,5 @@ in
     }) enabledNetworks);
   };
 
-  meta.maintainers = [ numinit ];
+  meta.maintainers = with maintainers; [ numinit ];
 }
