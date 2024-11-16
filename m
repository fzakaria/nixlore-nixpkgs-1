From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Sat, 16 Nov 2024 13:30:14 +0000
Message-ID: <317333.rc1844977995@nixpkgs.nixlore.dev>
In-Reply-To: <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev> <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#discussion_r1844977995
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -136,12 +133,17 @@ mapAliases {
> [...]
>    inherit (pkgs) node-red; # added 2024-10-06
>    inherit (pkgs) nodemon; # added 2024-06-28
> -  npm = pkgs.nodejs.overrideAttrs (old: { meta = old.meta // { mainProgram = "npm"; }; }); # added 2024-10-04
> +  npm = pkgs.nodejs.overrideAttrs (old: {
> +    meta = old.meta // {
> +      mainProgram = "npm";
> +    };
> +  }); # added 2024-10-04

~~Isn't that just formatting ?~~

Edit: yes, which is the point of one of the two commits. I read to fast.
