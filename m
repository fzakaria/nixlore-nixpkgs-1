From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urwidgets: init at v0.1.1
Date: Fri, 29 Dec 2023 02:49:03 +0000
Message-ID: <273552.rc1437957580@nixpkgs.nixlore.dev>
In-Reply-To: <273552.patch.3cfe7c8a56c6@nixpkgs.nixlore.dev>
References: <273552@nixpkgs.nixlore.dev> <273552.patch.3cfe7c8a56c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273552#discussion_r1437957580
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwidgets/default.nix b/pkgs/development/python-modules/urwidgets/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  passthru.optional-dependencies = {
> +    colors = [
> +      isort
> +    ];
> +  };
> +

```suggestion
```
It seems that they want isort and its dependency, color, for development, and color is not optional-dependencies for this package.
https://github.com/AnonymouX47/urwidgets/blob/daa1d1a70bd7727d563cd56574aece537c36a85e/requirements.txt#L3-L4
