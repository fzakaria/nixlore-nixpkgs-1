From: "phicyclist" <miscreanity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update to latest version and hash
Date: Thu, 01 May 2025 01:53:14 +0000
Message-ID: <403198.patch.447162ddb99e@nixpkgs.nixlore.dev>
In-Reply-To: <403198@nixpkgs.nixlore.dev>
References: <403198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403198/commits/447162ddb99e5357223f0a8405f9bd4eca216d9f
X-GitHub-Login: phicyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zettlr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zettlr/default.nix b/pkgs/applications/misc/zettlr/default.nix
index e84b1a93af97..1fdbe190ce82 100644
--- a/pkgs/applications/misc/zettlr/default.nix
+++ b/pkgs/applications/misc/zettlr/default.nix
@@ -2,7 +2,7 @@
 
 builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
   zettlr = {
-    version = "3.4.3";
-    hash = "sha256-Xb9zszbkHWAaIcu74EGQH0PVbuXIZXH/dja1F1Hkx1c=";
+    version = "3.4.4";
+    hash = "sha256-ApgmHl9WoAmWl03tqv01D0W8orja25f7KZUFLhlZloQ=";
   };
 }
