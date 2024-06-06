From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/modules/virtualisation/virtualbox-guest.nix
Date: Thu, 06 Jun 2024 13:44:54 +0000
Message-ID: <317756.patch.9b783db3459b@nixpkgs.nixlore.dev>
In-Reply-To: <317756@nixpkgs.nixlore.dev>
References: <317756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317756/commits/9b783db3459b9b2b984b6be9cc04c4232c174221
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-guest.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index 69ea8f24c3d0..db9bdb085dcf 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -33,10 +33,7 @@ in
 {
   ###### interface
   imports = [
-    (mkRenamedOptionModule
-      [ "virtualisation" "virtualbox" "guest" "draganddrop" ]
-      [ "virtualisation" "virtualbox" "guest" "dragAndDrop" ]
-    )
+    (mkRenamedOptionModule [ "virtualisation" "virtualbox" "guest" "draganddrop" ] [ "virtualisation" "virtualbox" "guest" "dragAndDrop" ])
   ];
 
   options.virtualisation.virtualbox.guest = {
