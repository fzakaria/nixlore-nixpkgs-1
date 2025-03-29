From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: Add missing nixosTests to passthru.tests
Date: Sat, 29 Mar 2025 23:25:13 +0000
Message-ID: <394466.patch.9f97c585eb6a@nixpkgs.nixlore.dev>
In-Reply-To: <394466@nixpkgs.nixlore.dev>
References: <394466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394466/commits/9f97c585eb6a98c5134f6a720ba937be39375d7f
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 481e1d2b6069..5a16b91a9d19 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -59,7 +59,7 @@ let
 
       passthru = {
         tests = {
-          inherit (nixosTests) syncthing syncthing-init syncthing-relay;
+          inherit (nixosTests) syncthing syncthing-init syncthing-many-devices syncthing-no-settings syncthing-relay;
         };
         updateScript = nix-update-script { };
       };
