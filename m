From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] haskellPackages: clean up overrides (part 1)
Date: Mon, 10 Feb 2025 22:11:28 +0000
Message-ID: <381006.rc1949971528@nixpkgs.nixlore.dev>
In-Reply-To: <381006.patch.5244705e1978@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev> <381006.patch.5244705e1978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006#discussion_r1949971528
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -405,6 +381,7 @@ self: super: {
>    ] super.gitit;
>  
>    # 2024-03-10: Maintainance stalled, fixes unmerged: https://github.com/haskell/ThreadScope/pull/130
> +  # TODO: Confirm whether this can be removed once gtk is fixed on staging.

This seems to be a staging-problem, so can't test `haskellPackages.threadscope`. The PR is closed though, so there's a good chance that this can be removed.
