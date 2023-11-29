From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Wed, 29 Nov 2023 10:58:47 +0000
Message-ID: <267696.c1831671471@nixpkgs.nixlore.dev>
In-Reply-To: <267696@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#issuecomment-1831671471
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: undefined variable 'selfuryon'
> 
>        at /home/alea/.cache/nixpkgs-review/pr-267696-3/nixpkgs/pkgs/by-name/ei/eigenlayer-cli/package.nix:45:39:
> 
>            44|     license = licenses.bsl11;
>            45|     maintainers = with maintainers; [ selfuryon ];
>              |                                       ^
>            46|   };
> https://github.com/NixOS/nixpkgs/pull/267696 failed to build: Failed to list packages: nix-env failed with exit code 1
> ```
> 
> You need to push a separate commit adding yourself to the maintainer list.

Yeah, I added myself in an another PR (I hoped it will be merged before this one):
> Merge after https://github.com/NixOS/nixpkgs/pull/265354 because I added myself to maintainer list there
