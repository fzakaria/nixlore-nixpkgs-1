From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lavacli: init at 2.2.0
Date: Mon, 24 Feb 2025 23:51:20 +0000
Message-ID: <384855.rc1968587461@nixpkgs.nixlore.dev>
In-Reply-To: <384855.patch.a0ce21f5a6dc@nixpkgs.nixlore.dev>
References: <384855@nixpkgs.nixlore.dev> <384855.patch.a0ce21f5a6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384855#discussion_r1968587461
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavacli/package.nix b/pkgs/by-name/la/lavacli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    aiohttp
> +    jinja2
> +    requests
> +    ruamel-yaml
> +    voluptuous
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
remove with lib; as it increases eval times
