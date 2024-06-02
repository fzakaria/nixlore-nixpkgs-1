From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-grub: init at 1.0.0
Date: Sun, 02 Jun 2024 23:03:35 +0000
Message-ID: <316752.c2144049920@nixpkgs.nixlore.dev>
In-Reply-To: <316752@nixpkgs.nixlore.dev>
References: <316752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316752#issuecomment-2144049920
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT this package is a duplicate of what's being done in the main `catppuccin` derivation:
https://github.com/NixOS/nixpkgs/blob/ad57eef4ef0659193044870c731987a6df5cf56b/pkgs/by-name/ca/catppuccin/package.nix#L183-L185

This could probably be used inside you configs as `"${catppuccin}/grub"`
