From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wootility: 5.0.3 -> 5.0.6
Date: Fri, 25 Apr 2025 19:19:49 +0000
Message-ID: <401852.patch.02accdbc7fed@nixpkgs.nixlore.dev>
In-Reply-To: <401852@nixpkgs.nixlore.dev>
References: <401852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401852/commits/02accdbc7fed4be9b8f89af458d777ec3ce0c93f
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://wooting.io/wootility/changelogs?version=5.0.6
https://wooting.io/wootility/changelogs?version=5.0.5
https://wooting.io/wootility/changelogs?version=5.0.4
---
 pkgs/by-name/wo/wootility/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index 120627d4b6f8..4d05628ec553 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -7,10 +7,10 @@
 
 let
   pname = "wootility";
-  version = "5.0.3";
+  version = "5.0.6";
   src = fetchurl {
     url = "https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/Wootility-${version}.AppImage";
-    sha256 = "sha256-uDjxA8o/ZvWJzpwJFs2b6jXcaRBeNy04hkeZ3DGoXVs=";
+    sha256 = "sha256-9DFt8Hx39B7hgIQn22TPDva1mpxBYFtddNG+WNeqgF8=";
   };
 in
 
