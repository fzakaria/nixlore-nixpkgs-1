From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: init at 1.14.2
Date: Fri, 21 Mar 2025 20:41:45 +0000
Message-ID: <391924.rc2008306321@nixpkgs.nixlore.dev>
In-Reply-To: <391924.patch.201020854719@nixpkgs.nixlore.dev>
References: <391924@nixpkgs.nixlore.dev> <391924.patch.201020854719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391924#discussion_r2008306321
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-extldflags=-static"
> +    "-X=github.com/TecharoHQ/anubis.Version=v${version}"
> +  ];
> +
> +  checkFlags = [
> +    "-skip=^TestLookup$" # requires internet
> +  ];
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
