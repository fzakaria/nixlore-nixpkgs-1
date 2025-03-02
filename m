From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich.geodata: fix hash
Date: Sun, 02 Mar 2025 17:40:31 +0000
Message-ID: <386435.patch.e900029fd433@nixpkgs.nixlore.dev>
In-Reply-To: <386435@nixpkgs.nixlore.dev>
References: <386435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386435/commits/e900029fd433d997dda1f54ef0db4b349d196fb3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/sources.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index d3a300e3fb73..80100a86c5b1 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -20,7 +20,7 @@
     },
     "geonames": {
       "timestamp": "20250228235146",
-      "hash": "sha256-ACwhGe9506EIlClEVAj0yjy8PcooMscuLgZBjI2xWa8="
+      "hash": "sha256-hCnM/JjRMYolv6k8vxK3kwn6XCnUJxv/xSo2w8CWpHM="
     }
   }
 }
