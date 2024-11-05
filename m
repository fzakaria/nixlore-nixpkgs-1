From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzportable: init at 2.0.0-indev+20241012190425
Date: Tue, 05 Nov 2024 09:14:36 +0000
Message-ID: <312424.rc1828993930@nixpkgs.nixlore.dev>
In-Reply-To: <312424.patch.c548504474ae@nixpkgs.nixlore.dev>
References: <312424@nixpkgs.nixlore.dev> <312424.patch.c548504474ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312424#discussion_r1828993930
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nz/nzportable/assets.nix b/pkgs/by-name/nz/nzportable/assets.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Game asset repository for Nazi Zombies: Portable";
> +    homepage = "https://github.com/nzp-team/assets";
> +    # TODO license? upstream doesn't specify

I think it is licensed under `cc-by-sa-40`.
https://docs.nzp.gay/landing/#about
