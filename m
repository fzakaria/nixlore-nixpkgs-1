From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliflux: init at 1.8.0
Date: Sun, 30 Mar 2025 19:33:39 +0000
Message-ID: <391697.rc2020235717@nixpkgs.nixlore.dev>
In-Reply-To: <391697.patch.b4eaaeeef8e8@nixpkgs.nixlore.dev>
References: <391697@nixpkgs.nixlore.dev> <391697.patch.b4eaaeeef8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391697#discussion_r2020235717
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliflux/package.nix b/pkgs/by-name/cl/cliflux/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A terminal client for Miniflux RSS reader";
> +    homepage = "https://github.com/spencerwi/cliflux";
> +    changelog = "https://github.com/spencerwi/cliflux/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/spencerwi/cliflux/blob/v${version}/CHANGELOG.md";
```
