From: "purpole" <purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccmhunter: Init at 1.0.6-unstable-2024-10-30
Date: Fri, 08 Nov 2024 16:53:33 +0000
Message-ID: <353121.c2465269937@nixpkgs.nixlore.dev>
In-Reply-To: <353121@nixpkgs.nixlore.dev>
References: <353121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353121#issuecomment-2465269937
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/actions/runs/11726978537/job/32666931398?pr=353121 https://github.com/NixOS/nixpkgs/actions/runs/11726978539/job/32666931768?pr=353121
> 
> > pkgs/by-name/sc/sccmhunter/package.nix: not formatted
> > Some new/changed Nix files are not properly formatted
> > Please go to the Nixpkgs root directory, run `nix-shell`, then:
> > nixfmt 'pkgs/by-name/sc/sccmhunter/package.nix'
> 
> CI failed because the format does not match. Please make sure that each committed code has been formatted by `nixfmt-rfc-style`.
> 
> After that, please rebase your commits.
> 
> > maintainers: add purpole
> > sccmhunter: init at 1.0.6-unstable-2024-10-30
> 
> https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

I removed the dependency and also bumped the rev to the most recent upstream :slightly_smiling_face: Additionally the file is now formatted correctly and the commits are rebased.
