From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config seemed to set efiSysMountPoint to `/boot` isntead of `/boot/efi` in inappropriate situations
Date: Mon, 03 Jun 2024 10:42:14 +0000
Message-ID: <289848.c2144870938@nixpkgs.nixlore.dev>
In-Reply-To: <289848@nixpkgs.nixlore.dev>
References: <289848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289848#issuecomment-2144870938
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grerrg you must set NIXOS_INSTALL_BOOTLOADER=1 in order to install systemd-boot. `nixos-install` sets this by default.
