From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fichub-cli: init at 0.10.3
Date: Mon, 15 Jul 2024 10:21:41 +0000
Message-ID: <325173.rc1677609024@nixpkgs.nixlore.dev>
In-Reply-To: <325173.patch.aca2ed897385@nixpkgs.nixlore.dev>
References: <325173@nixpkgs.nixlore.dev> <325173.patch.aca2ed897385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325173#discussion_r1677609024
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fichub-cli/package.nix b/pkgs/by-name/fi/fichub-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    typer
> +  ];
> +
> +  meta = {
> +    description = "CLI for the fichub.net API";
> +    mainProgram = "fichub_cli";
> +    homepage = "https://github.com/FicHub/fichub-cli";
> +    license = lib.licenses.asl20;

missing `maintainers` (new packages must have maintainers)
