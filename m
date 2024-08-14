From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanprice: init at 20240619
Date: Wed, 14 Aug 2024 21:22:44 +0000
Message-ID: <325901.rc1717568888@nixpkgs.nixlore.dev>
In-Reply-To: <325901.r2239219928@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev> <325901.r2239219928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901#discussion_r1717568888
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanprice/default.nix b/pkgs/development/python-modules/beanprice/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    longDescription = ''
> +      A script to fetch market data prices from various sources on the internet
> +      and render them for plain text accounting price syntax (and Beancount).
> +    '';
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ alapshin ];
> +    mainProgram = "bean-price";
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/beancount/beanprice";
    description = "Price quotes fetcher for Beancount";
    longDescription = ''
      A script to fetch market data prices from various sources on the internet
      and render them for plain text accounting price syntax (and Beancount).
    '';
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ alapshin ];
    mainProgram = "bean-price";
  };
```

https://github.com/NixOS/nixpkgs/issues/208242
