From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.4.5 -> 0.5.0
Date: Mon, 14 Apr 2025 14:44:20 +0000
Message-ID: <398018.rc2042308060@nixpkgs.nixlore.dev>
In-Reply-To: <398018.rc2040591587@nixpkgs.nixlore.dev>
References: <398018@nixpkgs.nixlore.dev> <398018.rc2040591587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398018#discussion_r2042308060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -34,30 +35,53 @@
> [...]
> +      (oldAttrs: {
> +        postPatch =
> +          oldAttrs.postPatch or ""
> +          + ''
> +            substituteInPlace meson.build \
> +              --replace-fail "gupnp-igd-1.0" "gupnp-igd-1.6"
> +          '';
> +      });

If it isn't is as hard as I thought initially then we can also wait a week or two or also three for the other to be merged.
