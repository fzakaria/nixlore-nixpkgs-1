From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: Correct wrong documentation in `getLib` etc
Date: Tue, 06 Feb 2024 12:49:16 +0000
Message-ID: <286518.rc1479723112@nixpkgs.nixlore.dev>
In-Reply-To: <286518.rc1478754855@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev> <286518.rc1478754855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518#discussion_r1479723112
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1075,10 +1075,10 @@ rec {
> 
>       Example:
>         getOutput "dev" pkgs.openssl
> -       => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-dev"
> +       => <<derivation /nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-dev>>

Pushed the review changes.
