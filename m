From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Wed, 24 Jul 2024 02:50:33 +0000
Message-ID: <317282.c2246761018@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2246761018
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @StellarSt0rm , glad that your issue is fixed.  However, `hardware.uinput.enable` is already [enabled][2] by the kanata module.

[2]: https://github.com/NixOS/nixpkgs/blob/63d37ccd2d178d54e7fb691d7ec76000740ea24a/nixos/modules/services/hardware/kanata.nix#L194
