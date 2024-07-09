From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pollymc-unwrapped: init at 8.0
Date: Tue, 09 Jul 2024 03:32:46 +0000
Message-ID: <325495.rc1669626346@nixpkgs.nixlore.dev>
In-Reply-To: <325495@nixpkgs.nixlore.dev>
References: <325495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325495#discussion_r1669626346
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +      Allows you to have multiple, separate instances of Minecraft (each with
> +      their own mods, texture packs, saves, etc) and helps you manage them and
> +      their associated options with a simple interface.
> +    '';
> +    homepage = "https://github.com/fn2006/PollyMC";
> +    changelog = "https://github.com/fn2006/PollyMC/releases/tag/${finalAttrs.src.rev}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ ];

New packages **must** have a maintainer.
