From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] das: 0.3.8 -> 1.0.3
Date: Sun, 18 Feb 2024 16:22:00 +0000
Message-ID: <289654.rc1493800177@nixpkgs.nixlore.dev>
In-Reply-To: <289654.patch.90abd5e27f7d@nixpkgs.nixlore.dev>
References: <289654@nixpkgs.nixlore.dev> <289654.patch.90abd5e27f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289654#discussion_r1493800177
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/das/package.nix b/pkgs/by-name/da/das/package.nix
> @@ -5,26 +5,28 @@
> [...]
> +    hash = "sha256-3d2sYxht4AMxz9K7Hm9VYWJ0bTfVFeGZFC+wGwteXCQ=";
> +    fetchSubmodules = true;
>    };
>  
> +  nativeBuildInputs = [
> +    python3.pkgs.poetry-core
> +    python3.pkgs.pythonRelaxDepsHook
> +  ];

```suggestion
```

Can be removed, same content will be identical line 24-27 as `pythonRelaxDepsHook` is not needed.
