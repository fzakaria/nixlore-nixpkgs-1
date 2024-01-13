From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.bun: mark broken for musl
Date: Sat, 13 Jan 2024 14:26:36 +0000
Message-ID: <280717.rc1451535051@nixpkgs.nixlore.dev>
In-Reply-To: <280717.rc1451517552@nixpkgs.nixlore.dev>
References: <280717@nixpkgs.nixlore.dev> <280717.rc1451517552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280717#discussion_r1451535051
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -94,5 +94,8 @@ stdenvNoCC.mkDerivation rec {
>      ];
>      maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman coffeeispower ];
>      platforms = builtins.attrNames passthru.sources;
> +    # Broken for Musl at 2023-01-13, tracking issue:

Thanks! Done.
