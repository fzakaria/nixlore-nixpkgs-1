From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: fix build
Date: Sun, 29 Dec 2024 19:31:20 +0000
Message-ID: <368507.c2564819778@nixpkgs.nixlore.dev>
In-Reply-To: <368507@nixpkgs.nixlore.dev>
References: <368507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368507#issuecomment-2564819778
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221 Here is my `nixos-rebuild.log` file attached.

I'm guessing that because the package `hplip` holds the exact same version number `3.24.4` on both [`nixos-unstable`](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=hplip) and on [`nixos-unstable-small`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable-small/pkgs/by-name/hp/hplip/package.nix) it will default to the [`nixos-unstable`](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=hplip) package instead?

[nixos-rebuild.log](https://github.com/user-attachments/files/18270673/nixos-rebuild.log)
