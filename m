From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Files in /etc/fish/functions are not read
Date: Thu, 30 Jan 2025 15:04:51 +0000
Message-ID: <377948.c2624747464@nixpkgs.nixlore.dev>
In-Reply-To: <377948@nixpkgs.nixlore.dev>
References: <377948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377948#issuecomment-2624747464
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/nix/store/*-fish-3.7.1/etc/fish/functions` would be the functions which shipped with `fish` itself, so it makes sense to have the directory in the search path (though it's currently empty on nixos-unstable)

According to [Fish's documentation](https://fishshell.com/docs/current/language.html#autoloading-functions), functions shipped with Fish should go in `/usr/share/fish/functions`.
