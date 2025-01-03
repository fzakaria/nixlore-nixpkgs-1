From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/55] python313Packages.velbus-aio: 2024.11.1 -> 2024.12.3
Date: Fri, 03 Jan 2025 14:30:18 +0000
Message-ID: <370625.patch.b9f8f5385261@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/b9f8f53852611cabd059f1081f9118a0262f7c46
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Cereal2nd/velbus-aio/releases/tag/2024.12.3
---
 pkgs/development/python-modules/velbus-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index cbbe9107c87b..e94e4f0981cf 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "velbus-aio";
-  version = "2024.11.1";
+  version = "2024.12.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "Cereal2nd";
     repo = "velbus-aio";
     tag = version;
-    hash = "sha256-hYtZgr5HJj1zjiCXBK63086ke/oWhO9CyIvnN/JUPm4=";
+    hash = "sha256-tRcPwbvQBy0cmavAyEvhp6SimseeBYAMH9wAfC4fpKg=";
     fetchSubmodules = true;
   };
 
