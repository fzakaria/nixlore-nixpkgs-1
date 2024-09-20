From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/yggdrasil: add nagy as maintainer
Date: Fri, 20 Sep 2024 15:52:43 +0000
Message-ID: <343295.patch.6e77958a0994@nixpkgs.nixlore.dev>
In-Reply-To: <343295@nixpkgs.nixlore.dev>
References: <343295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343295/commits/6e77958a09946def21b1f1f1a4d7b718948c2859
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/yggdrasil.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
index 3953c81ef214..0fb51400d666 100644
--- a/nixos/modules/services/networking/yggdrasil.nix
+++ b/nixos/modules/services/networking/yggdrasil.nix
@@ -234,6 +234,6 @@ in
   );
   meta = {
     doc = ./yggdrasil.md;
-    maintainers = with lib.maintainers; [ gazally ehmry ];
+    maintainers = with lib.maintainers; [ gazally ehmry nagy ];
   };
 }
