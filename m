From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greed: init at 4.3
Date: Mon, 17 Feb 2025 06:28:51 +0000
Message-ID: <381720.rc1957682069@nixpkgs.nixlore.dev>
In-Reply-To: <381720.patch.7dd3605083e8@nixpkgs.nixlore.dev>
References: <381720@nixpkgs.nixlore.dev> <381720.patch.7dd3605083e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381720#discussion_r1957682069
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greed/package.nix b/pkgs/by-name/gr/greed/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [
> +    ncurses
> +  ];
> +
> +  nativeBuildInputs = [
> +    asciidoctor
> +  ];
> +

```suggestion

  passthru = {
    updateScript = gitUpdater { };
  };

```
