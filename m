From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.beanquery: init at 0.1.0
Date: Thu, 11 Jul 2024 14:10:47 +0000
Message-ID: <325917.rc1674087126@nixpkgs.nixlore.dev>
In-Reply-To: <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
References: <325917@nixpkgs.nixlore.dev> <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325917#discussion_r1674087126
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    homepage = "https://github.com/beancount/beanquery";
> +    description = "Beancount Query Language";
> +    longDescription = ''
> +      A customizable light-weight SQL query tool that works on tabular data,
> +      including Beancount.
> +    '';
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ alapshin ];

```suggestion
    maintainers = with maintainers; [ alapshin ];
    mainProgram = "bean-query";
```
https://github.com/beancount/beanquery/blob/7577b6c1b93cfdecd76e9c5f466e0ab96bddd045/pyproject.toml#L41-L42
