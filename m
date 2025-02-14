From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpq: 17.2 -> 17.3
Date: Fri, 14 Feb 2025 12:44:51 +0000
Message-ID: <382032.patch.bd404921bbef@nixpkgs.nixlore.dev>
In-Reply-To: <382032@nixpkgs.nixlore.dev>
References: <382032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382032/commits/bd404921bbef9780a934f697fa1f315297faf6e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/libpq.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index 0c064e45cf99..1aed582f39cd 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -29,11 +29,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpq";
-  version = "17.2";
+  version = "17.3";
 
   src = fetchurl {
     url = "mirror://postgresql/source/v${finalAttrs.version}/postgresql-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-gu8nwK83UWldf2Ti2WNYMAX7tqDD32PQ5LQiEdcCEWQ=";
+    hash = "sha256-E8GLNb9nqXvWOZJfxYHbf9Kq5NNUjqw5/NuNp0rOK+o=";
   };
 
   __structuredAttrs = true;
