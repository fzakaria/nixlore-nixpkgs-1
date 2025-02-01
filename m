From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.strip-tags: Init at 0.5.1
Date: Sat, 01 Feb 2025 23:17:20 +0000
Message-ID: <375957.rc1938363185@nixpkgs.nixlore.dev>
In-Reply-To: <375957.patch.3442181eb988@nixpkgs.nixlore.dev>
References: <375957@nixpkgs.nixlore.dev> <375957.patch.3442181eb988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375957#discussion_r1938363185
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strip-tags/package.nix b/pkgs/by-name/st/strip-tags/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "CLI tool for stripping tags from HTML";
> +    homepage = "https://github.com/simonw/strip-tags";
> +    changelog = "https://github.com/simonw/strip-tags/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ erethon ];

```suggestion
    maintainers = with lib.maintainers; [ erethon ];
    meta.mainProgram = ?;
```
Also, consider adding `versionCheckHook`.
