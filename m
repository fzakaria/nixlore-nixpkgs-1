From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nstallation-cd-graphical-calamares: plymouth errors
Date: Sat, 31 May 2025 08:33:32 +0000
Message-ID: <412565.c2924685470@nixpkgs.nixlore.dev>
In-Reply-To: <412565@nixpkgs.nixlore.dev>
References: <412565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412565#issuecomment-2924685470
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please re-run with `--show-trace`. It's incredibly unlikely that anything in [`boot.initrd.extraUtilsCommands`](https://github.com/NixOS/nixpkgs/blob/8e468f555076356cd11b4f52af9c9bbc5dcd3428/nixos/modules/system/boot/plymouth.nix#L285-L340) resolves to `null`.
