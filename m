From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-forecast: 0.1.0 -> 0.2.0
Date: Sat, 04 Jan 2025 07:13:00 +0000
Message-ID: <370794.rc1902651677@nixpkgs.nixlore.dev>
In-Reply-To: <370794.patch.5d3993b95de5@nixpkgs.nixlore.dev>
References: <370794@nixpkgs.nixlore.dev> <370794.patch.5d3993b95de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370794#discussion_r1902651677
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-forecast/package.nix b/pkgs/by-name/ni/nix-forecast/package.nix
> @@ -44,10 +45,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
>    meta = {
>      description = "Check the forecast for today's Nix builds";
>      homepage = "https://github.com/getchoo/nix-forecast";
> -    changelog = "https://github.com/getchoo/nix-forecast/releases/tag/${version}";
> +    changelog = "https://github.com/getchoo/nix-forecast/releases/tag/v${version}";

You can use src.tag for DRY
