From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] haskellPackages.applicative-quoters: remove jailbreak
Date: Mon, 10 Feb 2025 22:10:20 +0000
Message-ID: <381006.patch.b79a63e8d971@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/b79a63e8d971c3cdb564497572a93eb984cda053
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pointless to keep it, since the github repo has been deleted, there is
no maintainer and this has not been updated in more than 8 years - and
of course it's broken anyway.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bdcca7e48bc6..08a8020e9a89 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1115,9 +1115,6 @@ self: super: {
   # fails with sandbox
   yi-keymap-vim = dontCheck super.yi-keymap-vim;
 
-  # https://github.com/bmillwood/applicative-quoters/issues/6
-  applicative-quoters = doJailbreak super.applicative-quoters;
-
   # https://hydra.nixos.org/build/42769611/nixlog/1/raw
   # note: the library is unmaintained, no upstream issue
   dataenc = doJailbreak super.dataenc;
