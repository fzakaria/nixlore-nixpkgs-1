From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Can't set dhcp hostname
Date: Thu, 12 Dec 2024 15:58:01 +0000
Message-ID: <364198.c2539361617@nixpkgs.nixlore.dev>
In-Reply-To: <364198@nixpkgs.nixlore.dev>
References: <364198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364198#issuecomment-2539361617
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always inspect the config via `nixos-option system.nixos.distroId` (without flakes) or `nix eval FLAKE#nixosConfigurations.HOST.config.system.nixos.distroId` (with flakes)
