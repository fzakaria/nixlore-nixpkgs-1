From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/54] postgresql_15: 15.7 -> 15.8
Date: Thu, 15 Aug 2024 06:50:02 +0000
Message-ID: <334794.patch.aa98d6094328@nixpkgs.nixlore.dev>
In-Reply-To: <334794@nixpkgs.nixlore.dev>
References: <334794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334794/commits/aa98d6094328de28dcb30131e045b65063c6d259
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.postgresql.org/support/security/CVE-2024-7348/
Fixes CVE-2024-7348

(cherry picked from commit 47ed51b9598738225295a6e1a1b07dfa4605ce42)
---
 pkgs/servers/sql/postgresql/15.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
index a9bde7fd0e67..63f4928401ac 100644
--- a/pkgs/servers/sql/postgresql/15.nix
+++ b/pkgs/servers/sql/postgresql/15.nix
@@ -1,4 +1,4 @@
 import ./generic.nix {
-  version = "15.7";
-  hash = "sha256-pG/klIWrY4Xjnau7tlT10wSSBvds1pXiJCaHKVIJmPc=";
+  version = "15.8";
+  hash = "sha256-RANRX5pp7rPv68mPMLjGlhIr/fiV6Ss7I/W452nty2o=";
 }
