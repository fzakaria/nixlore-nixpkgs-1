From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Wed, 09 Jul 2025 14:50:42 +0000
Message-ID: <419494.rc2195234765@nixpkgs.nixlore.dev>
In-Reply-To: <419494.patch.372b488313b6@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.patch.372b488313b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2195234765
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dsym.nix b/nixos/tests/dsym.nix
> @@ -0,0 +1,35 @@
> [...]
> +  { pkgs, ... }:
> +  {
> +    name = "dsym";
> +
> +    nodes.machine =
> +      { config, pkgs, ... }:
> +      {
> +        imports = [ "/home/null/GIT/nixpkgs/nixos/modules/programs/dsym.nix" ];

This seems strange. The module should be available without extra imports.
