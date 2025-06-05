From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Thu, 05 Jun 2025 09:47:00 +0000
Message-ID: <413097.r2899624723@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#pullrequestreview-2899624723
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice change, love to see work on better CI. This could have prevented https://github.com/NixOS/nixpkgs/pull/395855#issuecomment-2887744326 from not notifying me, for example.

I did run the thing through `shellcheck`, found only one quoting issue (if `REPO_ROOT` is in a path with spaces). 

An option to drop the bash script could be to do a shell with `--argstr`, like how the maintainer update script works. But that might be more complexity than is necessary for this...
