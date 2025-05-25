From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmtpd-table-*: fix meta.description
Date: Sun, 25 May 2025 11:47:19 +0000
Message-ID: <410772.patch.81d29aecb9b1@nixpkgs.nixlore.dev>
In-Reply-To: <410772@nixpkgs.nixlore.dev>
References: <410772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410772/commits/81d29aecb9b1f56acdbd1eafc80347d5775f7c62
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensmtpd-table-ldap/package.nix      | 2 +-
 pkgs/by-name/op/opensmtpd-table-mysql/package.nix     | 2 +-
 pkgs/by-name/op/opensmtpd-table-passwd/package.nix    | 2 +-
 pkgs/by-name/op/opensmtpd-table-postgres/package.nix  | 2 +-
 pkgs/by-name/op/opensmtpd-table-redis/package.nix     | 2 +-
 pkgs/by-name/op/opensmtpd-table-socketmap/package.nix | 2 +-
 pkgs/by-name/op/opensmtpd-table-sqlite/package.nix    | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/opensmtpd-table-ldap/package.nix b/pkgs/by-name/op/opensmtpd-table-ldap/package.nix
index ac81d8d4a7d2..5315a507a27c 100644
--- a/pkgs/by-name/op/opensmtpd-table-ldap/package.nix
+++ b/pkgs/by-name/op/opensmtpd-table-ldap/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://www.opensmtpd.org/";
-    description = "ldap table for the OpenSMTPD mail server";
+    description = "LDAP tables for the OpenSMTPD mail server";
     changelog = "https://github.com/OpenSMTPD/table-ldap/releases/tag/${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/op/opensmtpd-table-mysql/package.nix b/pkgs/by-name/op/opensmtpd-table-mysql/package.nix
index c1bd227783b0..f99056999579 100644
--- a/pkgs/by-name/op/opensmtpd-table-mysql/package.nix
+++ b/pkgs/by-name/op/opensmtpd-table-mysql/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://www.opensmtpd.org/";
-    description = "ldap table for the OpenSMTPD mail server";
+    description = "MySQL or MariaDB tables for the OpenSMTPD mail server";
     changelog = "https://github.com/OpenSMTPD/table-mysql/releases/tag/${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/op/opensmtpd-table-passwd/package.nix b/pkgs/by-name/op/opensmtpd-table-passwd/package.nix
index 3a068ad41867..8a2cc3f1b691 100644
--- a/pkgs/by-name/op/opensmtpd-table-passwd/package.nix
+++ b/pkgs/by-name/op/opensmtpd-table-passwd/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://www.opensmtpd.org/";
-    description = "passwd table for the OpenSMTPD mail server";
+    description = "passwd tables for the OpenSMTPD mail server";
     changelog = "https://github.com/OpenSMTPD/table-passwd/releases/tag/${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/op/opensmtpd-table-postgres/package.nix b/pkgs/by-name/op/opensmtpd-table-postgres/package.nix
index 3e62a3cb7eb7..a82b54151572 100644
--- a/pkgs/by-name/op/opensmtpd-table-postgres/package.nix
+++ b/pkgs/by-name/op/opensmtpd-table-postgres/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://www.opensmtpd.org/";
-    description = "ldap table for the OpenSMTPD mail server";
+    description = "PostgreSQL tables for the OpenSMTPD mail server";
     changelog = "https://github.com/OpenSMTPD/table-postgres/releases/tag/${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/op/opensmtpd-table-redis/package.nix b/pkgs/by-name/op/opensmtpd-table-redis/package.nix
index e4f1cb775a9d..4847713ccda4 100644
--- a/pkgs/by-name/op/opensmtpd-table-redis/package.nix
+++ b/pkgs/by-name/op/opensmtpd-table-redis/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://www.opensmtpd.org/";
-    description = "ldap table for the OpenSMTPD mail server";
+    description = "Redis tables for the OpenSMTPD mail server";
     changelog = "https://github.com/OpenSMTPD/table-redis/releases/tag/${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/op/opensmtpd-table-socketmap/package.nix b/pkgs/by-name/op/opensmtpd-table-socketmap/package.nix
index e3346765857c..cd873fa73ece 100644
--- a/pkgs/by-name/op/opensmtpd-table-socketmap/package.nix
+++ b/pkgs/by-name/op/opensmtpd-table-socketmap/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://www.opensmtpd.org/";
-    description = "ldap table for the OpenSMTPD mail server";
+    description = "socketmap tables the OpenSMTPD mail server";
     changelog = "https://github.com/OpenSMTPD/table-socketmap/releases/tag/${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/op/opensmtpd-table-sqlite/package.nix b/pkgs/by-name/op/opensmtpd-table-sqlite/package.nix
index a85f91f48f17..d2b812e2b427 100644
--- a/pkgs/by-name/op/opensmtpd-table-sqlite/package.nix
+++ b/pkgs/by-name/op/opensmtpd-table-sqlite/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://www.opensmtpd.org/";
-    description = "ldap table for the OpenSMTPD mail server";
+    description = "SQLite tables for the OpenSMTPD mail server";
     changelog = "https://github.com/OpenSMTPD/table-sqlite/releases/tag/${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
