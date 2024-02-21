From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqld: add shyim as maintainer
Date: Wed, 21 Feb 2024 19:12:17 +0000
Message-ID: <290473.patch.f590833da63a@nixpkgs.nixlore.dev>
In-Reply-To: <290473@nixpkgs.nixlore.dev>
References: <290473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290473/commits/f590833da63a2b3759b6d043a2d051c0b5ea19cd
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/sqld/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/sqld/default.nix b/pkgs/servers/sql/sqld/default.nix
index c741dd0f14c7..baa570bc525d 100644
--- a/pkgs/servers/sql/sqld/default.nix
+++ b/pkgs/servers/sql/sqld/default.nix
@@ -58,6 +58,6 @@ rustPlatform.buildRustPackage rec {
     description = "LibSQL with extended capabilities like HTTP protocol, replication, and more";
     homepage = "https://github.com/libsql/sqld";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = with lib.maintainers; [ dit7ya shyim ];
   };
 }
