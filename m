From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] haskellPackages.pontarius-xmpp: remove jailbreak
Date: Mon, 10 Feb 2025 22:10:19 +0000
Message-ID: <381006.patch.07dd75398bfb@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/07dd75398bfb64f84541c9326b3c0ac3f26e66f7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works!
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f3f5c4720eb3..bdcca7e48bc6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1112,9 +1112,6 @@ self: super: {
     (self.generateOptparseApplicativeCompletions [ "idris" ])
   ];
 
-  # https://github.com/pontarius/pontarius-xmpp/issues/105
-  pontarius-xmpp = dontCheck super.pontarius-xmpp;
-
   # fails with sandbox
   yi-keymap-vim = dontCheck super.yi-keymap-vim;
 
