From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luv: 1.48.0-2 -> 1.50.0-1
Date: Sat, 29 Mar 2025 06:29:53 +0000
Message-ID: <393966.c2763188499@nixpkgs.nixlore.dev>
In-Reply-To: <393966@nixpkgs.nixlore.dev>
References: <393966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393966#issuecomment-2763188499
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not a problem if we dont run 100% of the tests. In the sandbox it's hard anyway but it's helpful to detect some big breakage so feel free to remove the tests that dont pass, ideally with a comment. If we build from a git checkout rather than tarball it's fine.

This package is generated from luarocks. Tarball from luarocks doesn't have tests in it. So this is possible only if we package this manually (not using luarocks-packages-updater). Is this what you want me to do?

Edit: I didn't find any custom lua packages. Looks like all of them are packaged with the updater. Source url is taken from rockspec. How should I proceed?

Edit 2: found a couple of packages in `pkgs/top-level/lua-packages.nix`.
