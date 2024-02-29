From: "Naxdy" <naxdy@polskalemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma6: add `kcmutils` to `environment.systemPackages`
Date: Thu, 29 Feb 2024 19:59:27 +0000
Message-ID: <292400.patch.9ac7d3ec8bc9@nixpkgs.nixlore.dev>
In-Reply-To: <292400@nixpkgs.nixlore.dev>
References: <292400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292400/commits/9ac7d3ec8bc9a247c49f031c0bf677fbb669d8cf
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
index bc246b1af278..ea4f09eecf1f 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma6.nix
@@ -85,6 +85,7 @@ in {
 
         kactivitymanagerd
         kde-cli-tools
+        kcmutils
         kglobalacceld
         kwrited # wall message proxy, not to be confused with kwrite
 
