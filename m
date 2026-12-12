From: "PierreBorine" <PierreBorine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.restore: remove as deprecated
Date: Sat, 12 Dec 2026 10:53:44 +0000
Message-ID: <600115.rc4898189149@nixpkgs.nixlore.dev>
In-Reply-To: <600115.rc4869138891@nixpkgs.nixlore.dev>
References: <600115@nixpkgs.nixlore.dev> <600115.rc4869138891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600115#discussion_r4898189149
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/default.nix b/pkgs/by-name/ya/yazi/plugins/default.nix
> @@ -72,12 +75,22 @@ let
> [...]
> +  (extends plugins)
> +  (extends aliases)
> +  (extends (_: _: { inherit mkYaziPlugin; }))
> +  lib.makeExtensible
>  ]
> -// {
> -  inherit mkYaziPlugin;
> -}

Done :)
