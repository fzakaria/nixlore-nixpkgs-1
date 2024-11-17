From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.bash_env: init at 0.13.0
Date: Sun, 17 Nov 2024 18:37:25 +0000
Message-ID: <343036.c2481421392@nixpkgs.nixlore.dev>
In-Reply-To: <343036@nixpkgs.nixlore.dev>
References: <343036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343036#issuecomment-2481421392
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Misterio77 judging from the README.md at https://github.com/tesujimath/bash-env-nushell the plugin is deprecated in favor of the nu "module" that is for now provided in the same repo as the plugin.

So technically it took long enough for a PR for a package to get merged into nixpkgs that the program that the package was made for got deprecated before the PR was merged which is funny in my opinion.

Using the module is as simple as `use /path/to/bash-env.nu` and it is only 38 lines of nu code which makes it work with any nu version.
But it requires [bash-env-json](https://github.com/tesujimath/bash-env-json) to be in the path. So I will create a package for it.
