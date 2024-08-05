From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] update staging URL
Date: Mon, 05 Aug 2024 04:07:24 +0000
Message-ID: <332392.patch.37ffad4523ed@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/37ffad4523ed0ead64a22a54c6d7826abf14c707
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/netboot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/systems/netboot.nix b/systems/netboot.nix
index c52ec304aac8..c1129bef6d2f 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -21,7 +21,7 @@ let
           xnode = {
             admin = {
               enable = true;
-              remoteDir = "https://dpl-backend-staging.up.railway.app/xnodes/functions";
+              remoteDir = "http://dpl-staging.openmesh.network/xnodes/functions";
             };
           };
         };
@@ -50,7 +50,7 @@ let
                                 nixpkgs.config.allowUnfree = true;
                                 services.openmesh.xnode.admin = {
                                   enable = true;
-                                  remoteDir = "https://dpl-backend-staging.up.railway.app/xnodes/functions";
+                                  remoteDir = "https://dpl-staging.openmesh.network/xnodes/functions";
                                 };
                                 users.users = {
                                   "xnode" = {
