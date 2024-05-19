From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apkleaks: 2.6.1 -> 2.6.2
Date: Sun, 19 May 2024 19:57:33 +0000
Message-ID: <312983.patch.8c8c688678c7@nixpkgs.nixlore.dev>
In-Reply-To: <312983@nixpkgs.nixlore.dev>
References: <312983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312983/commits/8c8c688678c7d0d7516f55a8f038d0155db9139b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/apkleaks/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/apkleaks/default.nix b/pkgs/tools/security/apkleaks/default.nix
index 29a0b17ccb32..bc5564cb9fc1 100644
--- a/pkgs/tools/security/apkleaks/default.nix
+++ b/pkgs/tools/security/apkleaks/default.nix
@@ -6,15 +6,15 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "apkleaks";
-  version = "2.6.1";
+  version = "2.6.2";
 
   disabled = python3.pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "dwisiswant0";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "0ysciv643p8gkqw2wp7zy4n07hihdcyil8d20lj86cpgga71rd64";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-a7zOowvhV9H91RwNDImN2+ecixY8g3WUotlBQVdmLgA=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
