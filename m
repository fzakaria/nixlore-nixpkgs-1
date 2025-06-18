From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_jdbc: 42.6.1 -> 42.7.7
Date: Wed, 18 Jun 2025 20:50:45 +0000
Message-ID: <417952.patch.b83d41dfea8e@nixpkgs.nixlore.dev>
In-Reply-To: <417952@nixpkgs.nixlore.dev>
References: <417952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417952/commits/b83d41dfea8ef9ece9845e0647fa9eb51eb81d9b
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-49146.

Changes:
https://github.com/pgjdbc/pgjdbc/blob/REL42.7.7/CHANGELOG.md
---
 pkgs/by-name/po/postgresql_jdbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postgresql_jdbc/package.nix b/pkgs/by-name/po/postgresql_jdbc/package.nix
index f1358eb83455..11ca18979e58 100644
--- a/pkgs/by-name/po/postgresql_jdbc/package.nix
+++ b/pkgs/by-name/po/postgresql_jdbc/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation rec {
   pname = "postgresql-jdbc";
-  version = "42.6.1";
+  version = "42.7.7";
 
   src = fetchMavenArtifact {
     artifactId = "postgresql";
     groupId = "org.postgresql";
-    hash = "sha256-ywd0/X0JsjniHp0Es3RKQId7/0Y6jVjD9AfPfZdsNVc=";
+    hash = "sha256-FXlj1grmbWB+CUZujAzfgIfpyyDQFZiZ/8qWvKJShGA=";
     inherit version;
   };
 
