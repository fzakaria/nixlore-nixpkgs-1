From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Sun, 28 Jun 2026 13:57:24 +0000
Message-ID: <287308.c4826315338@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-4826315338
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ rg networking.interfaces nixos/modules/ -l
nixos/modules/tasks/network-interfaces-systemd.nix
nixos/modules/tasks/network-interfaces.nix
nixos/modules/tasks/network-interfaces-scripted.nix
nixos/modules/hardware/facter/networking/default.nix
nixos/modules/system/boot/initrd-network.nix
nixos/modules/virtualisation/google-compute-config.nix
nixos/modules/virtualisation/nixos-containers.nix
nixos/modules/rename.nix
nixos/modules/services/networking/tayga.nix
nixos/modules/services/security/hologram-agent.nix
nixos/modules/services/networking/yggdrasil.md
nixos/modules/services/networking/dhcpcd.nix
nixos/modules/virtualisation/virtualbox-host.nix
```

I don't think that is *many* modules.
