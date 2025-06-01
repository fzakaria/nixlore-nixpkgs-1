From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sun, 01 Jun 2025 06:35:31 +0000
Message-ID: <412589.rc2118803216@nixpkgs.nixlore.dev>
In-Reply-To: <412589.rc2118017861@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev> <412589.rc2118017861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#discussion_r2118803216
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -174,6 +174,7 @@ mapAliases {
>    inherit (pkgs) pm2; # added 2024-01-22
>    inherit (pkgs) pnpm; # added 2024-06-26
>    postcss-cli = throw "postcss-cli has been removed because it was broken"; # added 2025-03-24
> +  inherit (pkgs) prettier; # added 2025-05-31

Thanks for the tip! I think I'll skip this for now, to follow the rest of the packages.
