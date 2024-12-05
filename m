From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satisfactorymodmanager: init at 3.0.3
Date: Thu, 05 Dec 2024 16:32:21 +0000
Message-ID: <348137.rc1871709847@nixpkgs.nixlore.dev>
In-Reply-To: <348137.patch.aea3e21b65f5@nixpkgs.nixlore.dev>
References: <348137@nixpkgs.nixlore.dev> <348137.patch.aea3e21b65f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348137#discussion_r1871709847
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satisfactorymodmanager/package.nix b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  nodejs,
> +  pnpm_8,
> +  wails,
> +  wrapGAppsHook3,
> +}:
> +
> +let
> +  # is this reproducible?

It's still the same now. Though I would think that at least "Noto Color Emoji" will be updated regularly.
