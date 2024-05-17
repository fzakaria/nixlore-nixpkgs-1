From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgx_ulid: 0.1.4 > 0.1.5
Date: Fri, 17 May 2024 08:28:40 +0000
Message-ID: <312398.patch.89b216d36fa3@nixpkgs.nixlore.dev>
In-Reply-To: <312398@nixpkgs.nixlore.dev>
References: <312398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312398/commits/89b216d36fa3b4d6b33ffbf20adcc62c2cf07e54
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgx_ulid.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
index 8a8f05bca4df..367625a3736c 100644
--- a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
@@ -4,16 +4,15 @@ buildPgrxExtension rec {
   inherit postgresql;
 
   pname = "pgx_ulid";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "pksunkara";
     repo = "pgx_ulid";
-    # rev: This is one commit past v0.1.4. It adds the Cargo.lock file.
-    rev = "566bc1b21fa88276d7d7c27dd3cd4b74458dbc10";
-    hash = "sha256-o6BnoaXIg4zbg86fTTcgydrl1JeykZxwDcvWz8+h31g=";
+    rev = "29a037e7e2dd8b18e4bb5e5ec4f9a6fe270e84bc";
+    hash = "sha256-zql7wtZQ+GDEpM0kld7vHCbWNHSpPKjYZgVWhx1GtvU=";
   };
-  cargoHash = "sha256-nUI+QXhNgcmqRU/dY3Sk8bwdndJE8TT00LEFoauZ97s=";
+  cargoHash = "sha256-kMo5wnQA8FakTEYebbpoKxMGi1SrFJQd45ZYHGUqVrY=";
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
