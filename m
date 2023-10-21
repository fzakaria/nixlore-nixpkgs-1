From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Sat, 21 Oct 2023 22:10:11 +0000
Message-ID: <261857.rc1367804451@nixpkgs.nixlore.dev>
In-Reply-To: <261857.patch.9a6d8764bf98@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev> <261857.patch.9a6d8764bf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#discussion_r1367804451
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -29,18 +29,36 @@ in
> [...]
> +
> +      For example, if your sdImage.populateFirmwareCommands were:
> +
> +        '''
> +          cp ''${pkgs.myBootLoader}/u-boot.bin firmware/
> +        '''
> +
> +      You need to conver it to a derivation creating a directory:

conver -> convert
