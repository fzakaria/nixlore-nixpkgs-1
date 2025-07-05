From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bypass-url-parser: init at 0.4.4
Date: Sat, 05 Jul 2025 14:15:30 +0000
Message-ID: <422694.rc2187314232@nixpkgs.nixlore.dev>
In-Reply-To: <422694.patch.84ff745fdc82@nixpkgs.nixlore.dev>
References: <422694@nixpkgs.nixlore.dev> <422694.patch.84ff745fdc82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422694#discussion_r2187314232
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bypass-url-parser/package.nix b/pkgs/by-name/by/bypass-url-parser/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "test_sample_cli_usage"
> +  ];
> +
> +  meta = {
> +    description = "Tool that tests URL bypasses to reach a 40X protected page";
> +    homepage = "https://github.com/laluka/bypass-url-parser";
> +    changelog = "https://github.com/laluka/bypass-url-parser/releases/tag/${src.tag}";
> +    license = lib.licenses.agpl3Only;

```suggestion
    license = lib.licenses.agpl3Plus;
```

https://github.com/laluka/bypass-url-parser/blob/main/pyproject.toml#L14
