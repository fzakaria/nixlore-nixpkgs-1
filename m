From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-grub: init at 1.0.0
Date: Mon, 03 Jun 2024 09:11:52 +0000
Message-ID: <316752.c2144688278@nixpkgs.nixlore.dev>
In-Reply-To: <316752@nixpkgs.nixlore.dev>
References: <316752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316752#issuecomment-2144688278
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT this package is a duplicate of what's being done in the main `catppuccin` derivation:
> 
> https://github.com/NixOS/nixpkgs/blob/ad57eef4ef0659193044870c731987a6df5cf56b/pkgs/by-name/ca/catppuccin/package.nix#L183-L185
> 
> This could probably be used inside you configs as `"${catppuccin}/grub"`

Doesn't really matter, catppuccin-plymouth and more are duplicated too. https://github.com/NixOS/nixpkgs/blob/17228842f82dd10f17ccc76203fce06ae150acb5/pkgs/by-name/ca/catppuccin-plymouth/package.nix#L10
