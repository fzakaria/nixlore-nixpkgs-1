From: "mnpqraven" <mnpqraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS SSH decryption with boot.zfs.extraPools is worse with systemd initrd than with scripted intird
Date: Tue, 03 Nov 2026 09:03:26 +0000
Message-ID: <291223.c6599530592@nixpkgs.nixlore.dev>
In-Reply-To: <291223@nixpkgs.nixlore.dev>
References: <291223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291223#issuecomment-6599530592
X-GitHub-Login: mnpqraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about `neededForBoot = true`, following what you said i managed to get through the initrd now, thanks! what you said was correct, i didn't have the legacy mounts updated after creating non-root pools in `hardware-configuration` ([my config](https://codeberg.org/mnpqraven/dotfiles_nix/src/commit/ae607009b72ee72bbac8e437087ead962c67869e/hosts/kaltsit/zfs/boot.nix) + [hardware-configuration](https://codeberg.org/mnpqraven/dotfiles_nix/src/commit/ae607009b72ee72bbac8e437087ead962c67869e/hosts/kaltsit/hardware-configuration.nix))

as for the `--watch` flag, it's mostly me trying out the config from [this blogpost](https://elis.nu/blog/2026/04/nixos-zfs-remote-unlock-over-ssh/) as i was updating nixpkgs today and saw the `postCommand` being gone and have to update my configurations. There's no deeper meaning other than my laziness to read up the docs
