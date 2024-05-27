From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: run JS test suite as part of the checks
Date: Mon, 27 May 2024 14:34:22 +0000
Message-ID: <313982.rc1616134425@nixpkgs.nixlore.dev>
In-Reply-To: <313982.patch.b26563aae2a1@nixpkgs.nixlore.dev>
References: <313982@nixpkgs.nixlore.dev> <313982.patch.b26563aae2a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313982#discussion_r1616134425
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -27,5 +27,14 @@ buildNodejs {
> [...]
> +    (fetchpatch2 {
> +      url = "https://github.com/nodejs/node/commit/e818eee5afa2b6c902954f2f6e198858c5f3e79c.patch";
> +      hash = "sha256-XA4CDWla8Uq/mq9BCXjAW0v9fw5T9YPAZUlZiYK2Idc=";
> +    })
> +    (fetchpatch2 {
> +      url = "https://github.com/nodejs/node/pull/53105.patch";
> +      hash = "sha256-K0EttzKpcPf3pKm3HVqn9xpPlKcNd3rkQSSgotDcSjQ=";
> +    })

We should wait for the PR to land upstream
