From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.ihp-hsx: jailbreak
Date: Sun, 19 Jan 2025 19:40:27 +0000
Message-ID: <375139.patch.9faa1bcdfbf4@nixpkgs.nixlore.dev>
In-Reply-To: <375139@nixpkgs.nixlore.dev>
References: <375139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375139/commits/9faa1bcdfbf439418e6ae367b9d306afc1e7fcb0
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 32c8b9917678..941230a5f8a6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3069,4 +3069,5 @@ self: super: {
     "--extra-include-dirs=${lib.getDev pkgs.opencascade-occt}/include/opencascade"
   ] super.opencascade-hs;
 
+  ihp-hsx = doJailbreak super.ihp-hsx;
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
