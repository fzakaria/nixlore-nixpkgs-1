From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/check-shell: only run if `shell.nix` or `./ci/**` is changed
Date: Sat, 30 Nov 2024 02:52:12 +0000
Message-ID: <360249.rc1864055634@nixpkgs.nixlore.dev>
In-Reply-To: <360249.rc1863984209@nixpkgs.nixlore.dev>
References: <360249@nixpkgs.nixlore.dev> <360249.rc1863984209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360249#discussion_r1864055634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
> @@ -2,6 +2,9 @@ name: "Check shell"
>  
>  on:
>    pull_request_target:
> +    paths:
> +      - 'shell.nix'
> +      - './ci/**'

Oh damn, good catch, I wouldn't have expected that!
