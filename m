From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmono, openmono-nerd, openmono-kinky: init at 1.001
Date: Fri, 04 Dec 2026 12:22:43 +0000
Message-ID: <596814.c7411360388@nixpkgs.nixlore.dev>
In-Reply-To: <596814@nixpkgs.nixlore.dev>
References: <596814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596814#issuecomment-7411360388
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204122243.GuYquh9LnSseQWp46JfpiW6JPRbMjToenwcBqPEc5C8@z>

> nit (non-blocking): consider adding `passthru.updateScript` with `nix-update-script` + `--subpackage` so `r-ryantm` can bump all three `openmono` packages together in a single PR:
> 
> * Docs: [Automatic package updates](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates)
> * Example: [`pkgs/by-name/pl/plemoljp/package.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pl/plemoljp/package.nix)

Thanks for the suggestion!!!
