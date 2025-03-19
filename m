From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: add gnupg to systemd service path
Date: Wed, 19 Mar 2025 19:18:06 +0000
Message-ID: <391358.patch.66558a30aa80@nixpkgs.nixlore.dev>
In-Reply-To: <391358@nixpkgs.nixlore.dev>
References: <391358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391358/commits/66558a30aa800a5b58b42ed3a0ce0f9544e688a0
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/renovate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
index 503aed8fdb91..20217a2405f4 100644
--- a/nixos/modules/services/misc/renovate.nix
+++ b/nixos/modules/services/misc/renovate.nix
@@ -100,6 +100,7 @@ in
       path = [
         config.systemd.package
         pkgs.git
+        pkgs.gnupg
       ] ++ cfg.runtimePackages;
 
       serviceConfig = {
