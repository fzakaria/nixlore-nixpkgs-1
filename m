From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mysql80: 8.0.41 -> 8.0.42
Date: Sat, 19 Apr 2025 17:12:48 +0000
Message-ID: <400127.patch.5d715c6b6fa2@nixpkgs.nixlore.dev>
In-Reply-To: <400127@nixpkgs.nixlore.dev>
References: <400127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400127/commits/5d715c6b6fa2121ad489b4703dab45d6adaf3cad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2025-21577
* CVE-2025-30682
* CVE-2025-30687
* CVE-2025-30688
* CVE-2025-21574
* CVE-2025-21575
* CVE-2025-30722
* CVE-2025-30693
* CVE-2025-30695
* CVE-2025-30715
* CVE-2025-21583
* CVE-2025-21584
* CVE-2025-21580
* CVE-2025-21581
* CVE-2025-21585
* CVE-2025-30689
* CVE-2025-21579
* CVE-2025-30696
* CVE-2025-30705
* CVE-2025-30683
* CVE-2025-30684
* CVE-2025-30685
* CVE-2025-30699
* CVE-2025-30704
* CVE-2025-30703
* CVE-2025-30681

https://dev.mysql.com/doc/relnotes/mysql/8.0/en/news-8-0-42.html
(cherry picked from commit f3603e626ff30d73fa4615f4cc1cd0aa8795cc79)
---
 pkgs/servers/sql/mysql/8.0.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index f92fa1d85103..ec4bd4d5e643 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -31,11 +31,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysql";
-  version = "8.0.41";
+  version = "8.0.42";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
-    hash = "sha256-AV0gj3OOKfRjQr9i4Hq1Oxg/MEQq/YE1SnkxrSP+jPc=";
+    hash = "sha256-XrIsIMILdlxYlMkBBIW9B9iptuv7YovP0wYHAXFVJv4=";
   };
 
   nativeBuildInputs = [
