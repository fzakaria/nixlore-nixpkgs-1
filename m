From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.daff: 1.3.46 -> 1.4.2
Date: Sun, 11 May 2025 11:17:07 +0000
Message-ID: <406144.patch.f9ced803403f@nixpkgs.nixlore.dev>
In-Reply-To: <406144@nixpkgs.nixlore.dev>
References: <406144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406144/commits/f9ced803403fcec614cacf2dc0338baf36eff300
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/daff/default.nix b/pkgs/development/python-modules/daff/default.nix
index d12b3245879b..d5dad88c976b 100644
--- a/pkgs/development/python-modules/daff/default.nix
+++ b/pkgs/development/python-modules/daff/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "daff";
-  version = "1.3.46";
+  version = "1.4.2";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ItDan9ajJ1tUySapyXsYD5JYqtZRE+oY8/7FLLrc2Bg=";
+    hash = "sha256-R/A5Htp+K1AR98ysAGuReKzLRlvLlKLJ8oQlf/9dJoY=";
   };
 
   # there are no tests
