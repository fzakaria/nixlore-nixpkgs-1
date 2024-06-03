From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-grub: init at 1.0.0
Date: Mon, 03 Jun 2024 18:16:53 +0000
Message-ID: <316752.rc1624871285@nixpkgs.nixlore.dev>
In-Reply-To: <316752.rc1624862460@nixpkgs.nixlore.dev>
References: <316752@nixpkgs.nixlore.dev> <316752.rc1624862460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316752#discussion_r1624871285
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-grub/package.nix b/pkgs/by-name/ca/catppuccin-grub/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  flavor ? "mocha", # override with your chosen flavor
> +}:
> +let
> +  version = "1.0.0";
> +in
> +stdenvNoCC.mkDerivation rec {

please read https://github.com/NixOS/nixpkgs/pull/316752#discussion_r1624871056
