From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: avoid expensive mypy builds on configuration changes
Date: Mon, 29 Apr 2024 13:02:21 +0000
Message-ID: <306339.c2082669651@nixpkgs.nixlore.dev>
In-Reply-To: <306339@nixpkgs.nixlore.dev>
References: <306339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306339#issuecomment-2082669651
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JulienMalka output of nvd diff /run/booted-system /run/current-system

nix profile diff-closures --profile /nix/var/nix/profiles/system
output is:
```
Version 8929 -> 8930:
  nixos-system-nixos: 24.05.20240429.bb54a0c → 24.05.20240429.3d7b4b7
  systemd: -15.5 KiB
  x95gq7vjlzrp2k67n95mgs37by7v1aa8-systemd: ∅ → ε, +15.2 KiB
```
