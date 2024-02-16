From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python311Packages.pandantic: init at 0.3.0
Date: Fri, 16 Feb 2024 10:18:48 +0000
Message-ID: <289147.rc1492246874@nixpkgs.nixlore.dev>
In-Reply-To: <289147@nixpkgs.nixlore.dev>
References: <289147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289147#discussion_r1492246874
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandantic/default.nix b/pkgs/development/python-modules/pandantic/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "test_read_with_lxml_dtype_backend"
> +  ];
> +
> +  meta = with lib; {
> +    description = "About
> +Enriches the Pydantic BaseModel class by adding the ability to validate dataframes using the schema and custom validators of the same BaseModel class.";
> +    homepage = "https://github.com/wesselhuising/pandantic";
> +    maintainers = with maintainers; [ yannip ];

If there is no license statement from upstream, the module has to be considered `unfree`.

```suggestion
    # https://github.com/wesselhuising/pandantic/issues/19
    license =licenses.unfree;
    maintainers = with maintainers; [ yannip ];
```

Perhaps we get a quick response: https://github.com/wesselhuising/pandantic/issues/19
