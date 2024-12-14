From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.tsearch_extras: 0.4 -> 0.3
Date: Sat, 14 Dec 2024 18:13:58 +0000
Message-ID: <365229.patch.74efece0309f@nixpkgs.nixlore.dev>
In-Reply-To: <365229@nixpkgs.nixlore.dev>
References: <365229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365229/commits/74efece0309fefcda91b59aced34795581de1432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/tsearch_extras.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix b/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
index ddde43a983b7..2f48329f694d 100644
--- a/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
+++ b/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
@@ -8,7 +8,7 @@
 
 buildPostgresqlExtension {
   pname = "tsearch-extras";
-  version = "0.4";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "zulip";
