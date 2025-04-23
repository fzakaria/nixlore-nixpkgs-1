From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.relative-motions: 25.2.7-unstable-2025-04-07 -> 25.4.8-unstable-2025-04-16
Date: Wed, 23 Apr 2025 04:23:45 +0000
Message-ID: <401021.patch.946fd06af27b@nixpkgs.nixlore.dev>
In-Reply-To: <401021@nixpkgs.nixlore.dev>
References: <401021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401021/commits/946fd06af27bbe8ec63aef4dcc848327edcb55f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix b/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix
index f215b9c0b7f3..c899450c6974 100644
--- a/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "relative-motions.yazi";
-  version = "25.2.7-unstable-2025-04-07";
+  version = "25.4.8-unstable-2025-04-16";
 
   src = fetchFromGitHub {
     owner = "dedukun";
     repo = "relative-motions.yazi";
-    rev = "61ae7950daeea3e1d960aa777b7a07cde4539b29";
-    hash = "sha256-L5B5X762rBoxgKrUi0uRLDmAOJ/jPALc2bP9MYLiGYw=";
+    rev = "ce2e890227269cc15cdc71d23b35a58fae6d2c27";
+    hash = "sha256-Ijz1wYt+L+24Fb/rzHcDR8JBv84z2UxdCIPqTdzbD14=";
   };
 
   meta = {
