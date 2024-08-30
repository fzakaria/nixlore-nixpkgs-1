From: "whowatchlist" <whowatchlist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.3.5 -> 0.4.0
Date: Fri, 30 Aug 2024 04:11:46 +0000
Message-ID: <338308.c2319982472@nixpkgs.nixlore.dev>
In-Reply-To: <338308@nixpkgs.nixlore.dev>
References: <338308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338308#issuecomment-2319982472
X-GitHub-Login: whowatchlist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Uses Cargo.lock from src instead of local
> 
> Unfortunately because you're providing `outputHashes`, this becomes IFD which is impermissible in nixpkgs. We'll have to continue vendoring the `Cargo.lock` file.
> 
> `nix-shell maintainers/scripts/update.nix --argstr package uv` should suffice to update everything including the lockfile.

Closing this PR then.
