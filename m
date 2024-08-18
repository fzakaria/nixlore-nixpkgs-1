From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python3Packages.uptime: remove rob from maintainers
Date: Sun, 18 Aug 2024 03:13:48 +0000
Message-ID: <335500.patch.f7d694ef56e8@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500/commits/f7d694ef56e8d885a21a249d72cb40d39ec63d65
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uptime/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/uptime/default.nix b/pkgs/development/python-modules/uptime/default.nix
index d20bd4dc5506..9d5f15da9d03 100644
--- a/pkgs/development/python-modules/uptime/default.nix
+++ b/pkgs/development/python-modules/uptime/default.nix
@@ -25,10 +25,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "uptime" ];
 
-  meta = with lib; {
+  meta = {
     description = "Cross-platform way to retrieve system uptime and boot time";
     homepage = "https://github.com/Cairnarvon/uptime";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ rob ];
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
   };
 }
