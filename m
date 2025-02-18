From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/mobilizon: minor format
Date: Tue, 18 Feb 2025 13:34:23 +0000
Message-ID: <383106.patch.7d0b83dde9b0@nixpkgs.nixlore.dev>
In-Reply-To: <383106@nixpkgs.nixlore.dev>
References: <383106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383106/commits/7d0b83dde9b0dea2f07f9f924fb3d9229ae56fb2
X-GitHub-Login: nixpkgs-ci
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
 
