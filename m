From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: hardcode pname values
Date: Thu, 05 Jun 2025 06:37:27 +0000
Message-ID: <413658.rc2128064398@nixpkgs.nixlore.dev>
In-Reply-To: <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
References: <413658@nixpkgs.nixlore.dev> <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413658#discussion_r2128064398
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
> @@ -67,9 +67,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        ];
>  
>        runtimeEnv = {
> -        PNAME = finalAttrs.pname;
> +        PNAME = "fishnet";
>          PKG_FILE = builtins.toString ./package.nix;
> -        GITHUB_REPOSITORY = "${finalAttrs.src.owner}/${finalAttrs.src.repo}";
> +        GITHUB_REPOSITORY = "lichess-org/fishnet";

This doesn't help overriding, I think
