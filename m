From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Thu, 15 Feb 2024 03:32:53 +0000
Message-ID: <285177.rc1490327474@nixpkgs.nixlore.dev>
In-Reply-To: <285177.rc1487197850@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.rc1487197850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1490327474
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/krita.section.md b/doc/packages/krita.section.md
> @@ -0,0 +1,27 @@
> [...]
> +list of default plugins at via `pkgs.krita.plugins`:
> +
> +```nix
> +(pkgs.krita.override {
> +    plugins = pkgs.krita.plugins ++ [
> +        pkgs.krita-plugin-gmic
> +        your-other-plugin
> +    ];

Yeah, the example is too long :+1:
