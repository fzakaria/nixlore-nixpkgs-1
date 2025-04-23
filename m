From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 23 Apr 2025 14:02:23 +0000
Message-ID: <382902.c2824421040@nixpkgs.nixlore.dev>
In-Reply-To: <382902@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#issuecomment-2824421040
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you rebase this on top of the latest `nixos-unstable` and add the plugin to the list inside `pkgs/by-name/ag/age/package.nix`?

Done and done. I hope I ran the nix formatter properly too and it doesn't now give errors.
```
$ nixfmt pkgs/by-name/ag/age-plugin-se/package.nix pkgs/by-name/ag/age/package.nix maintainers/maintainer-list.nix
```
