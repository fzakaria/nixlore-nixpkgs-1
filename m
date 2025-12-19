From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Fri, 19 Dec 2025 09:40:40 +0000
Message-ID: <387072.c3674314251@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3674314251
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > would be nice if we can do an option like how we do with [treefmt](https://search.nixos.org/packages?channel=25.11&show=nixfmt-tree&query=treefmt) with git-hooks.nix like `pre-commit-tree`.
> 
> uh, why? it was created for Nixfmt only because the formatter itself lost the ability to format multiple files

Actually nvm we just need a config option in pre-commit to go ahead with this like `pre-commit.withConfig`.
