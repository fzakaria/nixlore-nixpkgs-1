From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/mobilizon: minor format
Date: Thu, 16 Jan 2025 10:22:36 +0000
Message-ID: <374273.patch.92dfde3dd8ab@nixpkgs.nixlore.dev>
In-Reply-To: <374273@nixpkgs.nixlore.dev>
References: <374273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374273/commits/92dfde3dd8ab7c11de7ad841602e8400d4dfcf64
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mobilizon.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
index d130ed905428..c78f7104715d 100644
--- a/nixos/modules/services/web-apps/mobilizon.nix
+++ b/nixos/modules/services/web-apps/mobilizon.nix
@@ -455,7 +455,6 @@ in
               add_header Cache-Control "public, max-age=31536000, s-maxage=31536000, immutable";
             '';
           };
-
         };
       };
 
