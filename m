From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] haskellPackages.multistate: remove jailbreak
Date: Mon, 10 Feb 2025 22:10:18 +0000
Message-ID: <381006.patch.2365796c3244@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/2365796c3244dd84f297f539ca4a9c91d301a930
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works!
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ed68677eef7a..f3f5c4720eb3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1112,10 +1112,6 @@ self: super: {
     (self.generateOptparseApplicativeCompletions [ "idris" ])
   ];
 
-  # Too strict bound on hspec
-  # https://github.com/lspitzner/multistate/issues/9#issuecomment-1367853016
-  multistate = doJailbreak super.multistate;
-
   # https://github.com/pontarius/pontarius-xmpp/issues/105
   pontarius-xmpp = dontCheck super.pontarius-xmpp;
 
