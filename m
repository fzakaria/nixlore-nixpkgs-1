From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpm: init at 2.15.0
Date: Wed, 11 Jun 2025 11:06:55 +0000
Message-ID: <413778.rc2139856478@nixpkgs.nixlore.dev>
In-Reply-To: <413778.patch.06fc7294df6c@nixpkgs.nixlore.dev>
References: <413778@nixpkgs.nixlore.dev> <413778.patch.06fc7294df6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413778#discussion_r2139856478
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpm/package.nix b/pkgs/by-name/mc/mcpm/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    toml
> +    python-dotenv
> +    packaging
> +    colorama
> +  ];
> +
> +  meta = {
> +    description = "MCPM - Model Context Protocol Manager";

```suggestion
    description = "Model Context Protocol Manager";
```
