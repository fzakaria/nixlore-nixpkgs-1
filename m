From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Thu, 04 Jul 2024 16:21:30 +0000
Message-ID: <318525.rc1665896393@nixpkgs.nixlore.dev>
In-Reply-To: <318525.patch.a11caa6b2b52@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.patch.a11caa6b2b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1665896393
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,19 +1,132 @@
> [...]
> +  mihomo,
> +  dbip-country-lite,
> +  v2ray-geoip,
> +  v2ray-domain-list-community,
>  }:
> +let
> +  mihomo-alpha = mihomo.overrideAttrs (
> +    finalAttrs: previousAttrs: {

```suggestion
    {
```
I think they are safe to remove. Don't forget about the quotes.
