From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: add missing `pydub` dependency
Date: Tue, 11 Jun 2024 06:54:33 +0000
Message-ID: <319006.patch.942e30199856@nixpkgs.nixlore.dev>
In-Reply-To: <319006@nixpkgs.nixlore.dev>
References: <319006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319006/commits/942e30199856da87aedc7c6c825b837e9f6fd626
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
