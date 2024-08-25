From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sparsezoo: init at 1.8.1
Date: Sun, 25 Aug 2024 12:35:27 +0000
Message-ID: <337214.c2308816298@nixpkgs.nixlore.dev>
In-Reply-To: <337214@nixpkgs.nixlore.dev>
References: <337214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337214#issuecomment-2308816298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> result of `nixpkgs-lint --include-unfinished-lints pkgs/development/python-modules/{py-machineid,sparsezoo}` [1](https://github.com/natsukium/nixpkgs-lint/tree/620731fc7ec66b0c67e6b8ea039545f71ea78409)
> 
> ```
> Advice: redundant package in nativeBuildInputs
>     ╭─[pkgs/development/python-modules/sparsezoo/default.nix:44:25]
>     │
>  44 │   nativeBuildInputs = [ pythonRelaxDepsHook ];
>     │                       ───────────┬───────────  
>     │                                  ╰───────────── remove this from nativeBuildInputs
>     │                                  │             
>     │                                  ╰───────────── part of this list
> ────╯
> ```

Oh right, I forgot about this.
