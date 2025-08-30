From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Sat, 30 Aug 2025 03:36:37 +0000
Message-ID: <422562.rc2311763701@nixpkgs.nixlore.dev>
In-Reply-To: <422562.rc2310863365@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.rc2310863365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2311763701
X-GitHub-Login: SigmaSquadron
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

https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2250678245
I'm not sure what the best solution here is. We could have `linux ++ darwin ++ windows` && `badPlatforms = windows`
