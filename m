From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.duckduckgo-search: fix build failure
Date: Wed, 12 Jun 2024 13:53:29 +0000
Message-ID: <310576.rc1636508139@nixpkgs.nixlore.dev>
In-Reply-To: <310576.patch.28440a293f47@nixpkgs.nixlore.dev>
References: <310576@nixpkgs.nixlore.dev> <310576.patch.28440a293f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310576#discussion_r1636508139
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -1,57 +1,85 @@
> [...]
> +      };
> +    }
> +  );
> +in
>  buildPythonPackage rec {
>    pname = "duckduckgo-search";
> -  version = "5.0";
> +  version = "v5.3.1";

Since `v` is a prefix, could you remove it from `version`?
