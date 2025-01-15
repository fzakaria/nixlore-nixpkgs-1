From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hnix: fix build
Date: Wed, 15 Jan 2025 11:54:17 +0000
Message-ID: <373765.rc1916431505@nixpkgs.nixlore.dev>
In-Reply-To: <373765.patch.f11d13868b54@nixpkgs.nixlore.dev>
References: <373765@nixpkgs.nixlore.dev> <373765.patch.f11d13868b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373765#discussion_r1916431505
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2464,6 +2464,15 @@ self: super: {
>    # 2022-03-16: Upstream stopped updating bounds https://github.com/haskell-hvr/base-noprelude/pull/15
>    base-noprelude = doJailbreak super.base-noprelude;
>  
> +  # 2024-01-14: Support hashable 1.5 https://github.com/kowainik/relude/pull/463/

We still have hashable 1.4.7.0 :)

```suggestion
  # 2024-01-14: Support hedgehog 1.5 https://github.com/kowainik/relude/pull/463/
```
