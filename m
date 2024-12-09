From: "Dmitry Voronin" <hi@voronind.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zapret: remove maintainer
Date: Mon, 09 Dec 2024 08:01:27 +0000
Message-ID: <363494.patch.9451bb51c25b@nixpkgs.nixlore.dev>
In-Reply-To: <363494@nixpkgs.nixlore.dev>
References: <363494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363494/commits/9451bb51c25b61fe8955189178b93a2e0e62e0a9
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index b66221007d42..ee4177736496 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -214,7 +214,6 @@ in
   );
 
   meta.maintainers = with lib.maintainers; [
-    voronind
     nishimara
   ];
 }
