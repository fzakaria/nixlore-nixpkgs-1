From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-23.11: unbreak hopenpgp-tools
Date: Sat, 06 Jan 2024 12:20:52 +0000
Message-ID: <279117.rc1443737296@nixpkgs.nixlore.dev>
In-Reply-To: <279117.patch.9649ff1c8f9b@nixpkgs.nixlore.dev>
References: <279117@nixpkgs.nixlore.dev> <279117.patch.9649ff1c8f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279117#discussion_r1443737296
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -152448,7 +152448,6 @@ self: {
>         description = "hOpenPGP-based command-line tools";
>         license = lib.licenses.agpl3Plus;
>         hydraPlatforms = lib.platforms.none;

You'll need to remove this line as well, otherwise hydra won't build the package.
