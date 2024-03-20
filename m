From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/haskell-modules/configuration-common.nix
Date: Wed, 20 Mar 2024 11:04:16 +0000
Message-ID: <297432.patch.66fe6c0a4214@nixpkgs.nixlore.dev>
In-Reply-To: <297432@nixpkgs.nixlore.dev>
References: <297432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297432/commits/66fe6c0a4214c898c5618d6b3a9f4af9861b19ab
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1f7ddd8b2829..2dc0627b214d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2984,6 +2984,7 @@ self: super: {
     hash = "sha256-hT4IZw70DxTw6iMofQHjPycz6IE6U76df72ftR2UB6Q=";
   }) (super.HaskellNet-SSL.override { connection = self.crypton-connection; });
 
+  # https://github.com/isovector/type-errors/issues/9
   type-errors = dontCheck super.type-errors;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
