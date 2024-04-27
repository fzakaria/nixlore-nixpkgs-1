From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/shiori: fix databaseUrl example
Date: Sat, 27 Apr 2024 02:43:58 +0000
Message-ID: <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
In-Reply-To: <307123@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123/commits/d6cf181343c027988370693c624d220302759eb7
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/shiori.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
index 2dc76ca00fde..df3eeaef1618 100644
--- a/nixos/modules/services/web-apps/shiori.nix
+++ b/nixos/modules/services/web-apps/shiori.nix
@@ -44,7 +44,7 @@ in {
       databaseUrl = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
-        example = "postgresql:///shiori?host=/run/postgresql";
+        example = "postgres:///shiori?host=/run/postgresql";
         description = "The connection URL to connect to MySQL or PostgreSQL";
       };
     };
