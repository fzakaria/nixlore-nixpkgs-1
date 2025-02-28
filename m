From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] nixos/mobilizon: minor format
Date: Fri, 28 Feb 2025 01:55:18 +0000
Message-ID: <385695.patch.7d0b83dde9b0@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/7d0b83dde9b0dea2f07f9f924fb3d9229ae56fb2
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92dfde3dd8ab7c11de7ad841602e8400d4dfcf64)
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
 
