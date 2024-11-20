From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alembic: fix hash
Date: Wed, 20 Nov 2024 19:35:11 +0000
Message-ID: <357637.patch.458cfc165b5f@nixpkgs.nixlore.dev>
In-Reply-To: <357637@nixpkgs.nixlore.dev>
References: <357637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357637/commits/458cfc165b5f6f0516086856fb9b82779a05bed5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 408404d8fec02b0d2bdbe6f4d5142f9bbed258c6)
---
 pkgs/development/libraries/alembic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/alembic/default.nix b/pkgs/development/libraries/alembic/default.nix
index efe5a38c6263..103b480b5899 100644
--- a/pkgs/development/libraries/alembic/default.nix
+++ b/pkgs/development/libraries/alembic/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec
     owner = "alembic";
     repo = "alembic";
     rev = version;
-    sha256 = "sha256-PuVN5Ytls58G2BmwCHUHiMQ0rolH98Hlw/pp7cvpiAg=";
+    hash = "sha256-EJZvbaGP9aea/UvcXmFbI3Y2/xTkdqORdzyz5ch931A=";
   };
 
   # note: out is unused (but required for outputDoc anyway)
