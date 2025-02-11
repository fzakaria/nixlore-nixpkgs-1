From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] haskellPackages: clean up overrides (part 2)
Date: Tue, 11 Feb 2025 21:43:08 +0000
Message-ID: <381264.rc1951651069@nixpkgs.nixlore.dev>
In-Reply-To: <381264.rc1951582980@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev> <381264.rc1951582980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264#discussion_r1951651069
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2054,10 +2054,6 @@ self: super: {
>    # 2025-02-11: Too strict bounds on tasty-quickcheck < 0.11
>    exact-pi = doJailbreak super.exact-pi;
> 
> -  # Too strict bounds on dimensional
> -  # https://github.com/enomsg/science-constants-dimensional/pull/1
> -  science-constants-dimensional = doJailbreak super.science-constants-dimensional;

Odd. It does for me now, too. Will drop that commit.
