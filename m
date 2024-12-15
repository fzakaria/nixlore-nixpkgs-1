From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] racket: refactor and add features, 8.14 -> 8.15, mark Darwin as `badPlatforms`
Date: Sun, 15 Dec 2024 04:54:40 +0000
Message-ID: <365194.rc1885490376@nixpkgs.nixlore.dev>
In-Reply-To: <365194.rc1885362744@nixpkgs.nixlore.dev>
References: <365194@nixpkgs.nixlore.dev> <365194.rc1885362744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365194#discussion_r1885490376
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -1,209 +1,109 @@
> [...]
> +
> +    src = previousAttrs.src.override {
> +      hash = "sha256-qrjMDbM27S04KAPHCK1VqV/FKkQ2yRL2FvfEnUhFriw=";
> +    };
> +
> +    FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ freefont_ttf ]; };
> +
> +    libraries =

Actually I don't know what this means; they are just left by the previous maintainers. I'll give a try for alternatives.
