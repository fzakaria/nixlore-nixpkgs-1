From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] das: 0.3.8 -> 1.0.3
Date: Sun, 18 Feb 2024 16:23:39 +0000
Message-ID: <289654.rc1493800391@nixpkgs.nixlore.dev>
In-Reply-To: <289654.patch.90abd5e27f7d@nixpkgs.nixlore.dev>
References: <289654@nixpkgs.nixlore.dev> <289654.patch.90abd5e27f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289654#discussion_r1493800391
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/das/package.nix b/pkgs/by-name/da/das/package.nix
> @@ -5,26 +5,28 @@
> [...]
> -      --replace 'pandas = "^1.4.2"' 'pandas = "*"'
> +      --replace 'netaddr = "^0.8.0"' 'netaddr = "*"'
>    '';
>  
> -  nativeBuildInputs = with python3.pkgs; [
> -    poetry-core
> -  ];
> -

Leave this at this position. It helps if the building blocks are more or less in order of the execution.
