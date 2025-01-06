From: "MasterEvarior" <MasterEvarior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flex-launcher: init at 2.2
Date: Mon, 06 Jan 2025 19:15:27 +0000
Message-ID: <371212.rc1904539597@nixpkgs.nixlore.dev>
In-Reply-To: <371212.rc1903588140@nixpkgs.nixlore.dev>
References: <371212@nixpkgs.nixlore.dev> <371212.rc1903588140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371212#discussion_r1904539597
X-GitHub-Login: MasterEvarior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flex-launcher/package.nix b/pkgs/by-name/fl/flex-launcher/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildInputs = [
> +    SDL2
> +    SDL2_ttf
> +    SDL2_image
> +    inih
> +  ];
> +

You're right. The [manual](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript), links [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) which then links [here](https://github.com/Mic92/nix-update).
