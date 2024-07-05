From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nixpkgs-staging-bisecter
Date: Fri, 05 Jul 2024 13:42:40 +0000
Message-ID: <324093.c2210903045@nixpkgs.nixlore.dev>
In-Reply-To: <324093@nixpkgs.nixlore.dev>
References: <324093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324093#issuecomment-2210903045
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-staging-bisecter` only supports commands starting by `nix-build`

> The first run will run the specified nix-build command with `--dry-build` on all commits in the git bisect range to determine rebuild counts, so this will be very slow

> If you change the behavior of the command during the bisection (in my example by changing `temp/vm.nix`) you must invalidate the cache by nuking `$XDG_CACHE_HOME/bisecter`.

Seems like there are a lot of footguns and problems, is this software actually useful?
