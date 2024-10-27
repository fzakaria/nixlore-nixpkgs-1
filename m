From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Sun, 27 Oct 2024 18:10:43 +0000
Message-ID: <333837.rc1818153108@nixpkgs.nixlore.dev>
In-Reply-To: <333837.rc1818151801@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.rc1818151801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1818153108
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +        [
> +          aspell
> +          xclip
> +          xdg-utils
> +        ]
> +      else
> +        [ ]
> +    );

Ah thanks. I looked around for `optionalList` but didn't see it, since it's named `optionals` I guess.
