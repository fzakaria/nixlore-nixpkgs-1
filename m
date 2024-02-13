From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Tue, 13 Feb 2024 05:17:16 +0000
Message-ID: <285177.rc1487197850@nixpkgs.nixlore.dev>
In-Reply-To: <285177.patch.1816172445bb@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.patch.1816172445bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1487197850
X-GitHub-Login: sifmelcara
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

I think this should simply be `plugins = [ pkgs.krita-plugin-gmic your-other-plugin ];`?
