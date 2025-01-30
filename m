From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-unroll: init at 0-unstable-2024-11-04
Date: Thu, 30 Jan 2025 15:02:49 +0000
Message-ID: <377968.c2624741830@nixpkgs.nixlore.dev>
In-Reply-To: <377968@nixpkgs.nixlore.dev>
References: <377968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377968#issuecomment-2624741830
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The output binary has a shebang
> 
> ```
> #! /usr/bin/env nix-shell
> #! nix-shell -i bash -p git nix rWrapper rPackages.jsonlite rPackages.processx rPackages.dplyr rPackages.plyr rPackages.stringr -I nixpkgs=.
> ```
> 
> Maybe it would be good to wrap the output binary with those packages (and remove them from the shebang). Unless there is a reason not to.

Good idea. Done.
