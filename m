From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argc: 1.14.0 -> 1.17.0
Date: Tue, 19 Mar 2024 02:28:15 +0000
Message-ID: <292869.rc1529603258@nixpkgs.nixlore.dev>
In-Reply-To: <292869.rc1529602775@nixpkgs.nixlore.dev>
References: <292869@nixpkgs.nixlore.dev> <292869.rc1529602775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292869#discussion_r1529603258
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/argc/default.nix b/pkgs/development/tools/argc/default.nix
> @@ -1,23 +1,24 @@
> [...]
> +    hash = "sha256-OvWXlb1LfUDLOAwAD/LAxoR8Wg8CAgWPXg6d76X/CJI=";
>    };
>  
> -  cargoHash = "sha256-D1T9FWTvwKtAYoqFlR2OmLRLGWhPJ9D8J7lq/QKcBoM=";
> +  cargoHash = "sha256-8NbVVSu2y8jgx6z8K4pjKidnRY74DQtYB6ueW7oIPx0=";
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [installShellFiles];

Please use nixpkgs-fmt or `nixfmt` (which should be available) https://github.com/NixOS/rfcs/pull/166
