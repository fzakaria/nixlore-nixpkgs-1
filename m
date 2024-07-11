From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanprice: init at 20240619
Date: Thu, 11 Jul 2024 14:04:20 +0000
Message-ID: <325901.rc1674076620@nixpkgs.nixlore.dev>
In-Reply-To: <325901.r2171994974@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev> <325901.r2171994974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901#discussion_r1674076620
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanprice/default.nix b/pkgs/development/python-modules/beanprice/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  dependencies = [
> +    beancount
> +    python-dateutil
> +    regex
> +    requests
> +  ];
> +

Could you add `pythonImportsCheck` for a smoke test?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck
