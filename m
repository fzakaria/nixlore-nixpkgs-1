From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zabbix-agent2-plugin-postgresql: format
Date: Sun, 04 Aug 2024 16:37:43 +0000
Message-ID: <332290.patch.7c05cf6b0eaf@nixpkgs.nixlore.dev>
In-Reply-To: <332290@nixpkgs.nixlore.dev>
References: <332290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332290/commits/7c05cf6b0eaf5bfff82c9ac22debcdf23224bc42
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../za/zabbix-agent2-plugin-postgresql/package.nix       | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix b/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
index af85aa692f37..87879b5a8a48 100644
--- a/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
+++ b/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
@@ -1,4 +1,8 @@
-{ lib, buildGoModule, fetchurl }:
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+}:
 
 buildGoModule rec {
   pname = "zabbix-agent2-plugin-postgresql";
@@ -15,7 +19,8 @@ buildGoModule rec {
     description = "Required tool for Zabbix agent integrated PostgreSQL monitoring";
     mainProgram = "postgresql";
     homepage = "https://www.zabbix.com/integrations/postgresql";
-    license = if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
+    license =
+      if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ gador ];
     platforms = lib.platforms.linux;
   };
