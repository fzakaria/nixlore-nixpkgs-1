From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Mon, 21 Oct 2024 14:41:59 +0000
Message-ID: <348149.rc1808962766@nixpkgs.nixlore.dev>
In-Reply-To: <348149.rc1799096678@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.rc1799096678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1808962766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -0,0 +1,267 @@
> [...]
> +    click
> +    jinja2
> +    lark
> +    setuptools
> +    stringcase
> +    build
> +    pip-tools
> +    black

Lets move this to the future when a black update breaks thing again or so
