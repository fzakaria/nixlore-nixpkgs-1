From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] haskellPackages: clean up overrides (part 1)
Date: Mon, 10 Feb 2025 23:24:24 +0000
Message-ID: <381006.rc1950036869@nixpkgs.nixlore.dev>
In-Reply-To: <381006.rc1949971528@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev> <381006.rc1949971528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006#discussion_r1950036869
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -405,6 +381,7 @@ self: super: {
>    ] super.gitit;
>  
>    # 2024-03-10: Maintainance stalled, fixes unmerged: https://github.com/haskell/ThreadScope/pull/130
> +  # TODO: Confirm whether this can be removed once gtk is fixed on staging.

We can also merge such a fix (if appropriate) into staging directly at the cost of having to solve a merge conflict, potentially.
