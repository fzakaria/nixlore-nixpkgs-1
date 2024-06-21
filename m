From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sdras.night-owl: init 2.0.1
Date: Fri, 21 Jun 2024 23:00:28 +0000
Message-ID: <320649.rc1649486579@nixpkgs.nixlore.dev>
In-Reply-To: <320649.patch.35dfce7af570@nixpkgs.nixlore.dev>
References: <320649@nixpkgs.nixlore.dev> <320649.patch.35dfce7af570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320649#discussion_r1649486579
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15796,6 +15796,12 @@
>      github = "plabadens";
>      githubId = 4303706;
>      keys = [ { fingerprint = "B00F E582 FD3F 0732 EA48  3937 F558 14E4 D687 4375"; } ];
> +  };
> +    pladypus = {

`pladypus` is out of indentation. I suggest you to use `nixfmt` on this file.

Using [nixfmt-rfc-style](https://search.nixos.org/packages?query=nixfmt) package from unstable.

> nix shell github:NixOS/nixpkgs/nixos-unstable#nixfmt-rfc-style

> nixfmt maintainers/maintainer-list.nix
