From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] open-webui: add missing `pydub` dependency
Date: Sun, 18 Aug 2024 17:07:26 +0000
Message-ID: <335642.patch.078590b729b6@nixpkgs.nixlore.dev>
In-Reply-To: <335642@nixpkgs.nixlore.dev>
References: <335642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335642/commits/078590b729b6bf3cf2cd9399209da57b748a4469
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 942e30199856da87aedc7c6c825b837e9f6fd626)
---
 pkgs/by-name/op/open-webui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 7f00dfbcb47c..a4948115aa34 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -94,6 +94,7 @@ python3.pkgs.buildPythonApplication rec {
     peewee
     peewee-migrate
     psycopg2
+    pydub
     pyjwt
     pymysql
     pypandoc
