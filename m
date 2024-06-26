From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 22:13:05 +0000
Message-ID: <320783.c2192708778@nixpkgs.nixlore.dev>
In-Reply-To: <320783@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#issuecomment-2192708778
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry but this PR is very confusing to me, and I tend to agree with most of @Janik-Haag's comments, and for sure using `writeTextDir` like that is way too messy.

I'm mostly confused because I didn't find any details in neither [the discourse thread](https://discourse.nixos.org/t/need-help-enabling-grammars-in-treesitter-python/39500), nor at https://github.com/ngi-nix/projects/issues/2104 and neither here about the target development setup. For example I wonder:

- What text editor do you use?
- Many text editors support installing such Grammers via the editor's package manager, why is that not an option? In the case of Neovim for example, we have an interface for that for sure ([example usage](https://gitlab.com/doronbehar/nixos-configs/-/blob/da0d0732683dc3871ee6ee8778a06faed876b7a3/overlays/shell-programs.nix#L39-76)). It is purely documented but still it is there.

I'm not familiar with the ecosystem of all of these python packages, including many of those I added in https://github.com/NixOS/nixpkgs/pull/316901 , so I won't be able to help a lot.
