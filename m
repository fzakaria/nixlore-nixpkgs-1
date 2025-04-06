From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: 3.5.0 -> 3.5.1
Date: Sun, 06 Apr 2025 02:24:12 +0000
Message-ID: <396463.patch.6dfaea182d02@nixpkgs.nixlore.dev>
In-Reply-To: <396463@nixpkgs.nixlore.dev>
References: <396463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396463/commits/6dfaea182d024605fe9af6b8d7665f265e6742fd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kozea/Radicale/compare/refs/tags/v3.5.0...v3.5.1

Changelog: https://github.com/Kozea/Radicale/blob/v3.5.1/CHANGELOG.md
---
 pkgs/by-name/ra/radicale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index c38563550262..494a72430b40 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "radicale";
-  version = "3.5.0";
+  version = "3.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kozea";
     repo = "Radicale";
     tag = "v${version}";
-    hash = "sha256-OWOCwioW0TPVk6vIkfVuAaYJdIWJ6Do4NcYWR/b3sQs=";
+    hash = "sha256-CM4ljD2fXwQIiJW135G9cIEO0YNmhbS0Cwiv0EU+Bsk=";
   };
 
   build-system = with python3.pkgs; [
@@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
       passlib
       vobject
       pika
-      python-dateutil
+      requests
       pytz # https://github.com/Kozea/Radicale/issues/816
       ldap3
     ]
