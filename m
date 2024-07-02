From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chance: init at 4.0.0
Date: Tue, 02 Jul 2024 18:07:28 +0000
Message-ID: <324090.rc1662961949@nixpkgs.nixlore.dev>
In-Reply-To: <324090.patch.699e2e9d1aa0@nixpkgs.nixlore.dev>
References: <324090@nixpkgs.nixlore.dev> <324090.patch.699e2e9d1aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324090#discussion_r1662961949
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chance/package.nix b/pkgs/by-name/ch/chance/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pkg-config
> +    rustPlatform.cargoSetupHook
> +    rustc
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [
> +    cairo

Guess you can safely removing all of those except `libadwaita`.
