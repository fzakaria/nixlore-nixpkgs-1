From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/syncthing-many-devices: Fix name
Date: Sat, 29 Mar 2025 23:08:24 +0000
Message-ID: <394460.patch.0c50eb001260@nixpkgs.nixlore.dev>
In-Reply-To: <394460@nixpkgs.nixlore.dev>
References: <394460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394460/commits/0c50eb001260766d2dca6fdabb38d36c80d5d2de
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/syncthing-many-devices.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/syncthing-many-devices.nix b/nixos/tests/syncthing-many-devices.nix
index 44bd15e29d91..b60569578071 100644
--- a/nixos/tests/syncthing-many-devices.nix
+++ b/nixos/tests/syncthing-many-devices.nix
@@ -149,7 +149,7 @@ import ./make-test-python.nix (
     '';
   in
   {
-    name = "syncthing-init";
+    name = "syncthing-many-devices";
     meta.maintainers = with lib.maintainers; [ doronbehar ];
 
     nodes.machine = {
