From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/49] haskellPackages.servant-auth-server: remove jailbreak
Date: Tue, 11 Feb 2025 20:13:28 +0000
Message-ID: <381264.patch.2d6398cc8ab6@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/2d6398cc8ab61ef25b01621d60713ed08110be88
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works!
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5dcb8793c6d6..60ed3be7c359 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1254,8 +1254,6 @@ self: super: {
 
   # dontCheck: https://github.com/haskell-servant/servant-auth/issues/113
   servant-auth-client = dontCheck super.servant-auth-client;
-  # Allow lens-aeson >= 1.2 https://github.com/haskell-servant/servant/issues/1703
-  servant-auth-server = doJailbreak super.servant-auth-server;
   # Allow hspec >= 2.10 https://github.com/haskell-servant/servant/issues/1704
   servant-foreign = doJailbreak super.servant-foreign;
 
