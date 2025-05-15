From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pykrige: init at 1.7.2
Date: Thu, 15 May 2025 16:13:29 +0000
Message-ID: <391955.rc2091547150@nixpkgs.nixlore.dev>
In-Reply-To: <391955.patch.1072cee6ed7f@nixpkgs.nixlore.dev>
References: <391955@nixpkgs.nixlore.dev> <391955.patch.1072cee6ed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391955#discussion_r2091547150
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykrige/default.nix b/pkgs/development/python-modules/pykrige/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Kriging Toolkit for Python";
> +    homepage = "https://github.com/GeoStat-Framework/PyKrige";
> +    changelog = "https://github.com/GeoStat-Framework/PyKrige/blob/v${version}/CHANGELOG.md";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ sikmir ];

```suggestion
    maintainers = [ lib.maintainers.sikmir ];
```
