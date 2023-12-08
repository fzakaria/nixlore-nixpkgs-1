From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Fri, 08 Dec 2023 09:05:11 +0000
Message-ID: <261266.rc1420133671@nixpkgs.nixlore.dev>
In-Reply-To: <261266.patch.87c91fb4b64f@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev> <261266.patch.87c91fb4b64f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#discussion_r1420133671
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    natsort
> +    python-dateutil
> +    pyyaml
> +  ];
> +
> +  pythonImportsCheck = [ "octodns" ];
> +
> +  passthru.withProviders = f: let

It would be nice to have a simple example.

I think `f` looks like a function, so `ps`, package set (or provider set?), would be better to read.
