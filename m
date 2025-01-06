From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flex-launcher: init at 2.2
Date: Mon, 06 Jan 2025 02:56:52 +0000
Message-ID: <371212.rc1903588140@nixpkgs.nixlore.dev>
In-Reply-To: <371212.patch.5ecf371f8dad@nixpkgs.nixlore.dev>
References: <371212@nixpkgs.nixlore.dev> <371212.patch.5ecf371f8dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371212#discussion_r1903588140
X-GitHub-Login: lucasew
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

`passthru.updateScript = gitUpdater {rev-prefix = "v";};`
