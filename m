From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linux-pf + uksmd
Date: Thu, 24 Apr 2025 20:09:47 +0000
Message-ID: <320657.c2828743362@nixpkgs.nixlore.dev>
In-Reply-To: <320657@nixpkgs.nixlore.dev>
References: <320657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320657#issuecomment-2828743362
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have uksmd packaged locally [here](https://github.com/pongo1231/nix-dotfiles/blob/master/pkgs/uksmd/default.nix). Though CachyOS has since then moved on to setting `MemoryKSM=true` for user@.service, getty@.service and a bunch of display managers. https://github.com/CachyOS/CachyOS-PKGBUILDS/tree/master/cachyos-ksm-settings
