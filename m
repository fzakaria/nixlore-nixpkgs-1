From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rippkgs: init at 1.1.0
Date: Thu, 18 Apr 2024 22:38:48 +0000
Message-ID: <305125.rc1571469838@nixpkgs.nixlore.dev>
In-Reply-To: <305125.patch.63f44f177df8@nixpkgs.nixlore.dev>
References: <305125@nixpkgs.nixlore.dev> <305125.patch.63f44f177df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305125#discussion_r1571469838
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rippkgs/package.nix b/pkgs/by-name/ri/rippkgs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sqlite
> +  ];
> +
> +  meta = {
> +    description = "A CLI for indexing and searching packages in Nix expressions";
> +    homepage = "https://github.com/replit/rippkgs";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ eclairevoyant ];

```suggestion
    maintainers = with lib.maintainers; [ eclairevoyant cdmistman ];
```
