From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 13:25:02 +0000
Message-ID: <316862.rc1624458572@nixpkgs.nixlore.dev>
In-Reply-To: <316862.rc1624249768@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.rc1624249768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624458572
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -243,6 +361,35 @@ rec {
> [...]
> +    : location of the option in the configuration as a list of strings.
> +
> +      e.g. ["boot" "loader "grub" "enable"]
> +
> +    `defs`
> +    : list of definition values and locations.
> +
> +      e.g. [ { file = "/foo.nix"; value = 1; } { file = "/bar.nix"; value = 2 } ]

Just took a look into the nixpkgs manual. It seems we don't explain the concept of option types. At all.... (there)
