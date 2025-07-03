From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepcool-digital-linux: init package and module
Date: Thu, 03 Jul 2025 06:09:11 +0000
Message-ID: <418236.rc2181935631@nixpkgs.nixlore.dev>
In-Reply-To: <418236.patch.9f9d9144e01d@nixpkgs.nixlore.dev>
References: <418236@nixpkgs.nixlore.dev> <418236.patch.9f9d9144e01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418236#discussion_r2181935631
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepcool-digital-linux/package.nix b/pkgs/by-name/de/deepcool-digital-linux/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/Nortank12/deepcool-digital-linux/releases/tag/v${finalAttrs.version}";
> +    description = "Linux version for the DeepCool Digital Windows software";
> +    homepage = "https://github.com/Nortank12/deepcool-digital-linux";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ NotAShelf ];
> +    mainProgram = "deepcool-digital-linux";

Should probably add `platforms = lib.platforms.linux;` due to the nature of the package
