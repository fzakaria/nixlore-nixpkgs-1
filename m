From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.luadbi-mysql: mark as broken
Date: Wed, 27 Mar 2024 09:25:33 +0000
Message-ID: <299449.patch.fa91d7b00435@nixpkgs.nixlore.dev>
In-Reply-To: <299449@nixpkgs.nixlore.dev>
References: <299449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299449/commits/fa91d7b00435fbea2afa2ce330f04b74cb8c08cb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index a397e59b8922..9ce33c412427 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -330,6 +330,7 @@ with prev;
       mariadb.client
       libmysqlclient
     ];
+    meta.broken = true;
   });
 
   luadbi-postgresql = prev.luadbi-postgresql.overrideAttrs (oa: {
