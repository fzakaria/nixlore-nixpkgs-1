From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airlift: init at 0.3.0
Date: Sun, 29 Oct 2023 17:56:40 +0000
Message-ID: <264166.rc1375482763@nixpkgs.nixlore.dev>
In-Reply-To: <264166@nixpkgs.nixlore.dev>
References: <264166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264166#discussion_r1375482763
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/airlift/default.nix b/pkgs/applications/misc/airlift/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    requests
> +  ];
> +  meta = with lib; {
> +    description = "A flexible, configuration driven CLI for Apache Airflow local development";
> +    homepage = "https://github.com/jl178/airlift";
> +    license = licenses.mit;
> +    changelog = "https://github.com/jl178/airlift/releases/tag/${src.rev}";
> +    maintainers = with maintainers; [ jl178 ];

```suggestion
    maintainers = with maintainers; [ jl178 ];
    mainProgram = "airlift";
```
