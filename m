From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf-hero: init at 1.0.4
Date: Wed, 09 Jul 2025 01:50:49 +0000
Message-ID: <423414.rc2193779854@nixpkgs.nixlore.dev>
In-Reply-To: <423414.patch.ae1dc0c57675@nixpkgs.nixlore.dev>
References: <423414@nixpkgs.nixlore.dev> <423414.patch.ae1dc0c57675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423414#discussion_r2193779854
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cf-hero/package.nix b/pkgs/by-name/cf/cf-hero/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "Tool that uses multiple data sources to discover the origin IP addresses of Cloudflare-protected web applications";
> +    homepage = "https://github.com/musana/CF-Hero";
> +    changelog = "https://github.com/musana/CF-Hero/releases/tag/${finalAttrs.src.tag}";

https://github.com/NixOS/nixpkgs/issues/367739
```suggestion
    changelog = "https://github.com/musana/CF-Hero/releases/tag/v${finalAttrs.version}";
```
