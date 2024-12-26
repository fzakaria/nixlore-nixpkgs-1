From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombl: init at 0.2.3
Date: Thu, 26 Dec 2024 20:04:16 +0000
Message-ID: <368329.rc1898088634@nixpkgs.nixlore.dev>
In-Reply-To: <368329.rc1898084897@nixpkgs.nixlore.dev>
References: <368329@nixpkgs.nixlore.dev> <368329.rc1898084897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368329#discussion_r1898088634
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tombl/package.nix b/pkgs/by-name/to/tombl/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoHash = "sha256-w6LiKSH0koxtWxieyob9e+u5kRdbJOda2mtD4FQBxq0=";
> +
> +  meta = {
> +    description = "Easily query TOML files from bash";
> +    homepage = "https://github.com/snyball/tombl";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ oskardotglobal ];

Done.
