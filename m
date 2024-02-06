From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm: replace itm-tools
Date: Tue, 06 Feb 2024 11:06:09 +0000
Message-ID: <285957.rc1479593782@nixpkgs.nixlore.dev>
In-Reply-To: <285957.patch.7c82b5144746@nixpkgs.nixlore.dev>
References: <285957@nixpkgs.nixlore.dev> <285957.patch.7c82b5144746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285957#discussion_r1479593782
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itm/package.nix b/pkgs/by-name/it/itm/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = "itm-decode";
> +    description = "ARMv7-M ITM packet protocol decoder library crate and CLI tool.";

Description shold not end with a period
