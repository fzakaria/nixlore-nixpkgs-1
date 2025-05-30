From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tfsort: init at 0.6.0
Date: Fri, 30 May 2025 14:24:07 +0000
Message-ID: <412346.rc2116029148@nixpkgs.nixlore.dev>
In-Reply-To: <412346.r2881509246@nixpkgs.nixlore.dev>
References: <412346@nixpkgs.nixlore.dev> <412346.r2881509246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412346#discussion_r2116029148
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfsort/package.nix b/pkgs/by-name/tf/tfsort/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "-w"
> +    "-X main.version=v${version}"
> +    "-X main.commit=${src.rev}"
> +    "-X main.date=2025-05-30"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A utility to sort Terraform variables, outputs, locals and terraform blocks";

`description` shold not start with article.

https://nixos.org/manual/nixpkgs/stable/#var-meta-description
