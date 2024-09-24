From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-python-client: init at 0.21.5
Date: Tue, 24 Sep 2024 07:33:16 +0000
Message-ID: <337741.rc1772788322@nixpkgs.nixlore.dev>
In-Reply-To: <337741.rc1772287177@nixpkgs.nixlore.dev>
References: <337741@nixpkgs.nixlore.dev> <337741.rc1772287177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337741#discussion_r1772788322
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-python-client/package.nix b/pkgs/by-name/op/openapi-python-client/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      typer
> +      typing-extensions
> +    ])
> +    ++ [ ruff ];
> +
> +  build-system = with python3Packages; [
> +    hatchling
> +  ];

cool, this makes sense, changed this and updated to 0.21.5
