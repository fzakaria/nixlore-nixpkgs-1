From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.shiny: init at 0.10.2
Date: Tue, 30 Jul 2024 03:44:16 +0000
Message-ID: <326910.rc1696231401@nixpkgs.nixlore.dev>
In-Reply-To: <326910.patch.52764879d1ed@nixpkgs.nixlore.dev>
References: <326910@nixpkgs.nixlore.dev> <326910.patch.52764879d1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326910#discussion_r1696231401
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    pytest-timeout
> +    pytest-rerunfailures
> +    pytest-cov
> +    pandas
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/posit-dev/py-shiny/py-shiny/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/posit-dev/py-shiny/blob/${src.rev}/CHANGELOG.md";
```
