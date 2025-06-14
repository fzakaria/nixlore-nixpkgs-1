From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] test2
Date: Sat, 14 Jun 2025 02:01:02 +0000
Message-ID: <416571.patch.4f28f8d037ea@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/4f28f8d037ea985d18caf64a3e0f9cc8932bb9b1
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                  | 1 +
 nixos/modules/services/networking/proxy-ns.nix | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34419e33f3f3..e328c775d36a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1278,6 +1278,7 @@
   ./services/networking/pptpd.nix
   ./services/networking/privoxy.nix
   ./services/networking/prosody.nix
+  ./services/networking/proxy-ns.nix
   ./services/networking/pyload.nix
   ./services/networking/quassel.nix
   ./services/networking/quicktun.nix
diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index d944d157c37a..7017ba881f7f 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -23,7 +23,6 @@ in
 {
   options.services.proxy-ns = {
     enable = lib.mkEnableOption "proxy-ns";
-    #    config = mkConfig;
     config = lib.mkOption { type = lib.type.path; };
     package = lib.mkPackageOption pkgs "proxy-ns";
   };
