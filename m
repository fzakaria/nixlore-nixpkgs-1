From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.citus: 12.1.6 -> 13.0.0
Date: Wed, 29 Jan 2025 02:56:34 +0000
Message-ID: <377681.patch.fd574fbfc481@nixpkgs.nixlore.dev>
In-Reply-To: <377681@nixpkgs.nixlore.dev>
References: <377681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377681/commits/fd574fbfc4818f5820c6865742ba7dd2bf87b841
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/citus.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index ec5aa5f90fcf..7877f48a7620 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -10,13 +10,13 @@
 
 buildPostgresqlExtension rec {
   pname = "citus";
-  version = "12.1.6";
+  version = "13.0.0";
 
   src = fetchFromGitHub {
     owner = "citusdata";
     repo = "citus";
     rev = "v${version}";
-    hash = "sha256-PYABH4e5Wp5hMvEQMRHjPL7gDVu8Wud6d+BzrBBMjIQ=";
+    hash = "sha256-1if/rYMQV1RG4ZkjqTFuFYu5f1JhJiMF4rCVo8gp7+8=";
   };
 
   buildInputs = [
