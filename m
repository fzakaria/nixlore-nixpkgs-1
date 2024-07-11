From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanprice: init at 20240619
Date: Thu, 11 Jul 2024 14:03:26 +0000
Message-ID: <325901.rc1674075043@nixpkgs.nixlore.dev>
In-Reply-To: <325901.r2171994974@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev> <325901.r2171994974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901#discussion_r1674075043
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanprice/default.nix b/pkgs/development/python-modules/beanprice/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    homepage = "https://github.com/beancount/beanprice";
> +    description = "Price quotes fetcher for Beancount";
> +    longDescription = ''
> +      A script to fetch market data prices from various sources on the internet
> +      and render them for plain text accounting price syntax (and Beancount).
> +    '';
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ alapshin ];

```suggestion
    maintainers = with maintainers; [ alapshin ];
    mainProgram = "bean-price";
```
Could you add `meta.mainProgram`?
https://github.com/beancount/beanprice/blob/e894c9182f4d16f9a46ccb87bdaeca1a7dede040/setup.py#L44-L48
