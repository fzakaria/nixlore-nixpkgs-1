From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.netbox-plugin-prometheus-sd: specify source hash
Date: Mon, 02 Dec 2024 12:59:32 +0000
Message-ID: <361076.patch.669cc837961e@nixpkgs.nixlore.dev>
In-Reply-To: <361076@nixpkgs.nixlore.dev>
References: <361076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361076/commits/669cc837961ee16137aedcaeb4d58bb4a1d96675
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 187deac429b5c1f384ae00bd5619d44e6e194a40)
---
 .../python-modules/netbox-plugin-prometheus-sd/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
index 66115f810258..24eb14c00748 100644
--- a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
+++ b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "FlxPeters";
     repo = "netbox-plugin-prometheus-sd";
     rev = "v${version}";
-    hash = lib.fakeHash;
+    hash = "sha256-UtvSkqs2PN3uxCB78hJjh0lZ1WbZGjDpwlKyeAGpiEM=";
   };
 
   nativeBuildInputs = [
