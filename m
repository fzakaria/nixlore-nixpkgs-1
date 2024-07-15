From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonModules.*, rabbitmq-server: Remove turion as maintainer
Date: Mon, 15 Jul 2024 12:33:37 +0000
Message-ID: <327350.patch.10c5a04ecf88@nixpkgs.nixlore.dev>
In-Reply-To: <327350@nixpkgs.nixlore.dev>
References: <327350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327350/commits/10c5a04ecf882204530d24e801f65e9255409800
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geomet/default.nix          | 1 -
 pkgs/development/python-modules/mysql-connector/default.nix | 1 -
 pkgs/development/python-modules/pyathena/default.nix        | 2 +-
 pkgs/servers/amqp/rabbitmq-server/default.nix               | 2 +-
 4 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/geomet/default.nix b/pkgs/development/python-modules/geomet/default.nix
index 58eb57fe6856..0172159ec6bd 100644
--- a/pkgs/development/python-modules/geomet/default.nix
+++ b/pkgs/development/python-modules/geomet/default.nix
@@ -38,7 +38,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/geomet/geomet/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      turion
       ris
     ];
   };
diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
index 5ed645720199..228b6bd89f02 100644
--- a/pkgs/development/python-modules/mysql-connector/default.nix
+++ b/pkgs/development/python-modules/mysql-connector/default.nix
@@ -67,7 +67,6 @@ buildPythonPackage rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [
       neosimsim
-      turion
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pyathena/default.nix b/pkgs/development/python-modules/pyathena/default.nix
index 8a81fa5b34f4..71c2d380d475 100644
--- a/pkgs/development/python-modules/pyathena/default.nix
+++ b/pkgs/development/python-modules/pyathena/default.nix
@@ -54,6 +54,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/laughingman7743/PyAthena/";
     changelog = "https://github.com/laughingman7743/PyAthena/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ turion ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index 25cadf2f4be9..70fc3e44e9cc 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -91,6 +91,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/rabbitmq/rabbitmq-server/releases/tag/v${version}";
     license = lib.licenses.mpl20;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ turion ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
