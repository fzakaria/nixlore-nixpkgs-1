From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airlift: init at 0.3.0
Date: Sun, 29 Oct 2023 16:19:09 +0000
Message-ID: <264166.rc1375467432@nixpkgs.nixlore.dev>
In-Reply-To: <264166.r1702988700@nixpkgs.nixlore.dev>
References: <264166@nixpkgs.nixlore.dev> <264166.r1702988700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264166#discussion_r1375467432
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airlift/default.nix b/pkgs/development/python-modules/airlift/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    kubernetes-helm
> +    kind
> +    docker
> +  ];
> +  meta = with lib; {
> +    description =
> +      "A flexible, configuration driven CLI for Apache Airflow local development";
> +    homepage = "https://github.com/jl178/airlift";

```suggestion
    homepage = "https://github.com/jl178/airlift";
    changelog = "https://github.com/jl178/airlift/releases/tag/${src.rev}";
```
Adding changelog is useful for future updates.
