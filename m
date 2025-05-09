From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: init at 1.3.1
Date: Fri, 09 May 2025 23:26:43 +0000
Message-ID: <405710.rc2082622722@nixpkgs.nixlore.dev>
In-Reply-To: <405710.patch.bcecded9ec6f@nixpkgs.nixlore.dev>
References: <405710@nixpkgs.nixlore.dev> <405710.patch.bcecded9ec6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405710#discussion_r2082622722
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgdboop/package.nix b/pkgs/by-name/sg/sgdboop/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  buildInputs = [
> +    curl
> +    gtk3
> +  ];
> +
> +  meta = {
> +    description = "A program used for applying custom artwork to Steam, using SteamGridDB";

I'm fine with changing this, but this description is taken from the "about" section at https://github.com/SteamGridDB/SGDBoop/

Do we want the description to deviate?
