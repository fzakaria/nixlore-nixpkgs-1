From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] haskellPackages: clean up overrides (part 2)
Date: Tue, 11 Feb 2025 20:50:24 +0000
Message-ID: <381264.rc1951582980@nixpkgs.nixlore.dev>
In-Reply-To: <381264.patch.33b132c6557a@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev> <381264.patch.33b132c6557a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264#discussion_r1951582980
X-GitHub-Login: sternenseemann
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

Still fails with
```
dimensional <=1.3
```
for me. Probably missing a bump in Stackage or hackage.
