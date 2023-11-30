From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: 0.7.1 -> 0.8.0
Date: Thu, 30 Nov 2023 18:10:37 +0000
Message-ID: <265937.c1834301759@nixpkgs.nixlore.dev>
In-Reply-To: <265937@nixpkgs.nixlore.dev>
References: <265937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265937#issuecomment-1834301759
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that was the expected behavior, since this is what the Nixpkgs
Manual[1] states about the similar `makeFlagsArray`:

> makeFlagsArray
>  
> A shell array containing additional arguments passed to make. You must use this instead of makeFlags if the arguments contain spaces, e.g.
>  
> ```nix
> preBuild = ''
>  makeFlagsArray+=(CFLAGS="-O0 -g" LDFLAGS="-lfoo -lbar")
> '';
> ```


[1]: https://nixos.org/manual/nixpkgs/stable/
