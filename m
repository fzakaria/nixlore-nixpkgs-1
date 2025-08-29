From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Fri, 29 Aug 2025 18:45:36 +0000
Message-ID: <422562.rc2310863365@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2310863365
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    changelog = "https://gitlab.com/OpenMW/openmw/-/blob/openmw-${finalAttrs.src.tag}/CHANGELOG.md";
> +    homepage = "https://openmw.org";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [
> +      marius851000
> +      sigmasquadron
> +    ];
> +    platforms = lib.platforms.unix;

Not sure if it's worth changing the platforms from `linux + darwin` to `unix`: the project's website declares only windows, macos and linux support and `unix` includes BSDs among others.
