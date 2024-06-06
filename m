From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/virtualisation/virtualbox-guest.nix
Date: Thu, 06 Jun 2024 13:44:55 +0000
Message-ID: <317756.patch.84c6aa45ea73@nixpkgs.nixlore.dev>
In-Reply-To: <317756@nixpkgs.nixlore.dev>
References: <317756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317756/commits/84c6aa45ea7356de3a50ced6c6ba1ad4c7e607f1
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-guest.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index db9bdb085dcf..b4933cffa2c0 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -31,7 +31,6 @@ let
   };
 in
 {
-  ###### interface
   imports = [
     (mkRenamedOptionModule [ "virtualisation" "virtualbox" "guest" "draganddrop" ] [ "virtualisation" "virtualbox" "guest" "dragAndDrop" ])
   ];
