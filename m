From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Full treewide Nix format and enforcement [skip treewide]
Date: Tue, 01 Apr 2025 17:47:43 +0000
Message-ID: <380990.rc2023393240@nixpkgs.nixlore.dev>
In-Reply-To: <380990.patch.2140bf39e417@nixpkgs.nixlore.dev>
References: <380990@nixpkgs.nixlore.dev> <380990.patch.2140bf39e417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380990#discussion_r2023393240
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -531,14 +531,31 @@ If you removed packages or made some major NixOS changes, write about it in the
> [...]
> +```
> +nix-shell --run treefmt
> +nix develop --command treefmt
> +nix fmt
> +```
> +
> +If you're starting your editor in `nix-shell` or `nix develop`,
> +you can also set it up to automatically format the file with `nixfmt` or `treefmt` on save.

Q: do we want to encourage running `nixfmt` manually or should we only document `treefmt`?
