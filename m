From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-23.11: unbreak hopenpgp-tools
Date: Sat, 06 Jan 2024 16:11:06 +0000
Message-ID: <279117.rc1443793806@nixpkgs.nixlore.dev>
In-Reply-To: <279117.rc1443737296@nixpkgs.nixlore.dev>
References: <279117@nixpkgs.nixlore.dev> <279117.rc1443737296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279117#discussion_r1443793806
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -152448,7 +152448,6 @@ self: {
>         description = "hOpenPGP-based command-line tools";
>         license = lib.licenses.agpl3Plus;
>         hydraPlatforms = lib.platforms.none;

This line is not present on master, as the file was regenerated before the merge from haskell-updates.
