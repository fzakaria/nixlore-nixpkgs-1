From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nile: 1.1.1 -> 1.1.2
Date: Mon, 16 Sep 2024 22:36:27 +0000
Message-ID: <342414.patch.97e880441afe@nixpkgs.nixlore.dev>
In-Reply-To: <342414@nixpkgs.nixlore.dev>
References: <342414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342414/commits/97e880441afedb93615cb8d274c404bddfd525e3
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/nile/default.nix b/pkgs/games/nile/default.nix
index cc1b4a9f8fe6..38fcced18127 100644
--- a/pkgs/games/nile/default.nix
+++ b/pkgs/games/nile/default.nix
@@ -13,7 +13,7 @@
 }:
 
 let
-  version = "1.1.1";
+  version = "1.1.2";
 in
 buildPythonApplication {
   pname = "nile";
@@ -24,7 +24,7 @@ buildPythonApplication {
     owner = "imLinguin";
     repo = "nile";
     rev = "v${version}";
-    hash = "sha256-wZdiUJH4sGYJqJ7Ssjl+30MiUbXupLzbSpiOU1M/3Fg=";
+    hash = "sha256-/C4b8wPKWHGgiheuAN7AvU+KcD5aj5i6KzgFSdTIkNI=";
   };
 
   disabled = pythonOlder "3.8";
