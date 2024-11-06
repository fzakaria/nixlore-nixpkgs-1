From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pingvin-share: update env variable name
Date: Wed, 06 Nov 2024 23:32:32 +0000
Message-ID: <354105.patch.ad6564b0c33f@nixpkgs.nixlore.dev>
In-Reply-To: <354105@nixpkgs.nixlore.dev>
References: <354105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354105/commits/ad6564b0c33fda65c92544f18e67e3c8da25147d
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/pingvin-share.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pingvin-share.nix b/nixos/modules/services/web-apps/pingvin-share.nix
index 2d637a82ba8e..6b2ddf4e9c02 100644
--- a/nixos/modules/services/web-apps/pingvin-share.nix
+++ b/nixos/modules/services/web-apps/pingvin-share.nix
@@ -145,7 +145,7 @@ in
         PRISMA_QUERY_ENGINE_LIBRARY = "${pkgs.prisma-engines}/lib/libquery_engine.node";
         PRISMA_INTROSPECTION_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/introspection-engine";
         PRISMA_FMT_BINARY = "${pkgs.prisma-engines}/bin/prisma-fmt";
-        PORT = toString cfg.backend.port;
+        BACKEND_PORT = toString cfg.backend.port;
         DATABASE_URL = "file:${cfg.dataDir}/pingvin-share.db?connection_limit=1";
         DATA_DIRECTORY = cfg.dataDir;
       };
