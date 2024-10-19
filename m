From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyqt6 (calibre dependency)
Date: Sat, 19 Oct 2024 12:38:21 +0000
Message-ID: <348845.c2423820991@nixpkgs.nixlore.dev>
In-Reply-To: <348845@nixpkgs.nixlore.dev>
References: <348845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348845#issuecomment-2423820991
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR is now in nixos-unstable. But I still get:
> 
> ```
>        > Test /get ... /nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux/setup: line 1721: 20784 Segmentation fault      (core dumped) python setup.py test ${EXCLUDED_FLAGS[@]}
> ```
> 
> Was anyone able to build it yet?

I have the same issue and created: https://github.com/NixOS/nixpkgs/issues/349755
