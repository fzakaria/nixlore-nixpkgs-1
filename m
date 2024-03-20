From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fused-effects: jailbreak + unbreak dependents
Date: Wed, 20 Mar 2024 14:15:28 +0000
Message-ID: <297228.rc1532158087@nixpkgs.nixlore.dev>
In-Reply-To: <297228.rc1532090436@nixpkgs.nixlore.dev>
References: <297228@nixpkgs.nixlore.dev> <297228.rc1532090436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297228#discussion_r1532158087
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -204,6 +204,9 @@ self: super: {
>    # Too strict bounds on optparse-applicative
>    weeder = lib.warnIf (lib.versionAtLeast super.weeder.version "2.8.0") "jailbreak on weeder may be obsolete" doJailbreak super.weeder;
>  
> +  # test dependency has incorrect upper bound but still supports the newer dependency

Makes sense, I guess I’ll open an issue on the fused-effects repo
