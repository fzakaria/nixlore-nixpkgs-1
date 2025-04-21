From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.sonarlint-nvim: init at 0-unstable-2025-04-18
Date: Mon, 21 Apr 2025 11:41:32 +0000
Message-ID: <377720.rc2052297485@nixpkgs.nixlore.dev>
In-Reply-To: <377720.patch.5949acdd6109@nixpkgs.nixlore.dev>
References: <377720@nixpkgs.nixlore.dev> <377720.patch.5949acdd6109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377720#discussion_r2052297485
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22382,6 +22382,12 @@
> [...]
>      githubId = 69694713;
>    };
> +  sinics = {
> +    name = "Zhifan";
> +    email = "nonno.felice69uwu@gmail.com";
> +    matrix = "@c3n21:matrix.org";
> +    githubId = 37077738;
> +  };

Thanks for this.
Could you however move this to a separate commit?

In the end, you should have:
- `maintainers: add sinics`
- `vimPlugins.sonarlint-nvim: init at 0-unstable-2025-04-18`
