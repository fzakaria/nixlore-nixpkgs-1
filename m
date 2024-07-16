From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fichub-cli: init at 0.10.3
Date: Tue, 16 Jul 2024 04:13:07 +0000
Message-ID: <325173.rc1678731455@nixpkgs.nixlore.dev>
In-Reply-To: <325173.rc1667629017@nixpkgs.nixlore.dev>
References: <325173@nixpkgs.nixlore.dev> <325173.rc1667629017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325173#discussion_r1678731455
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fichub-cli/package.nix b/pkgs/by-name/fi/fichub-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    click-plugins
> +    colorama
> +    loguru
> +    requests
> +    tqdm
> +    typer
> +  ];
> +

I used `pytestCheckHook` instead of explicitly calling `pytest` — is this okay?
