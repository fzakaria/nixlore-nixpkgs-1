From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 21 May 2025 20:02:01 +0000
Message-ID: <369283.c2899097156@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2899097156
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @cherrypiejam The file `pkgs/by-name/ty/typst/typst-packages-from-universe.toml` is 3 month old in `NixOS/nixpkgs`. Is there an automated procedure to update it ?
> 
> There's an script `./maintainers/scripts/update-typst-packages.py` for that. It will create `typst-packages-from-universe.toml` under the current working directory.
> 
> It wouldn't be 3 month old tho cuz I think I updated it one a month ago. I am happy to integrate it if there's a CI for automatic nixpkgs updating

Yeah we should automate the updates. Perhaps @emaryn could help ?
