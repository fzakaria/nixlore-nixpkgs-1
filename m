From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.plv8: 3.2.3 -> 3.2.4
Date: Wed, 09 Jul 2025 14:53:12 +0000
Message-ID: <423803.patch.2124fe75d11c@nixpkgs.nixlore.dev>
In-Reply-To: <423803@nixpkgs.nixlore.dev>
References: <423803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423803/commits/2124fe75d11c1325c978f559447d4a78e99ef229
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75132c6bad4eb0cfe7d0426f9aec7f950154aaee)
---
 pkgs/servers/sql/postgresql/ext/plv8/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/plv8/package.nix b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
index 5b4423171934..73e0288c0a77 100644
--- a/pkgs/servers/sql/postgresql/ext/plv8/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
@@ -17,13 +17,13 @@ let
 in
 postgresqlBuildExtension (finalAttrs: {
   pname = "plv8";
-  version = "3.2.3";
+  version = "3.2.4";
 
   src = fetchFromGitHub {
     owner = "plv8";
     repo = "plv8";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ivQZJSNn5giWF351fqZ7mBZoJkGtby5T7beK45g3Zqs=";
+    hash = "sha256-v4r/6qwDwb3+PQPYV3FqmIcDEkSr8F46PVlFnhUWUGc=";
   };
 
   patches = [
