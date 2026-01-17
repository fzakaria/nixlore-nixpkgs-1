From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: sometimes "OSError: [Errno 5] Input/output error" on `nixos-rebuild switch/boot` / `swtich-to-configuration`
Date: Sat, 17 Jan 2026 18:12:36 +0000
Message-ID: <418157.c3764174900@nixpkgs.nixlore.dev>
In-Reply-To: <418157@nixpkgs.nixlore.dev>
References: <418157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418157#issuecomment-3764174900
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rachitve6h2g if it corrupted and I didn't notice I was always able to resolve it using a live ISO:
```
sudo nixos-enter
/nix/var/nix/profiles/system/bin/switch-to-configuration boot`
```

you call also prepend `NIXOS_INSTALL_BOOTLOADER=1` to the `switch-to-configuration` command.

But I haven't had this issue since last writing here, so are you 100% certain that your disk is fine?
