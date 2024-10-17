From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.ibis-framework: remove dask input
Date: Thu, 17 Oct 2024 12:17:08 +0000
Message-ID: <349272.patch.66f3134f2e54@nixpkgs.nixlore.dev>
In-Reply-To: <349272@nixpkgs.nixlore.dev>
References: <349272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349272/commits/66f3134f2e541373c1327aa0377cd2dd577a208e
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibis-framework/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 16f3e395e762..de07c1d262df 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -7,7 +7,6 @@
   atpublic,
   black,
   clickhouse-connect,
-  dask,
   datafusion,
   db-dtypes,
   duckdb,
