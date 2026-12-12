From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg-gvm: 22.6.19 -> 22.6.20
Date: Sat, 12 Dec 2026 17:34:56 +0000
Message-ID: <601438.patch.ccc243ce6a24@nixpkgs.nixlore.dev>
In-Reply-To: <601438@nixpkgs.nixlore.dev>
References: <601438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601438/commits/ccc243ce6a24d2e70d823d26836dd1c3c7cb8d43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg-gvm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg-gvm.nix b/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
index d91a15d76173..975911aec289 100644
--- a/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
@@ -14,13 +14,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg-gvm";
-  version = "22.6.19";
+  version = "22.6.20";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "pg-gvm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L7igiihl6TXmKmEYP30crGsUP00JXQnaS+onf2ratgQ=";
+    hash = "sha256-RJxLtzSEmH9RwN13ZmPVuwrnrBSxCWOWZ+KiJORF3yw=";
   };
 
   nativeBuildInputs = [
