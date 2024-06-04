From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN block all connections when install as NixOS service
Date: Tue, 04 Jun 2024 15:40:59 +0000
Message-ID: <281102.c2147853083@nixpkgs.nixlore.dev>
In-Reply-To: <281102@nixpkgs.nixlore.dev>
References: <281102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281102#issuecomment-2147853083
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use a live boot stick of whichever distro you have at hand...

Simpler is
- Hit e on the bootloader menu.
- Hit Ctrl+e (to go to end of prompt) and type ` rescue` (with space).
- Enter sudo password when prompted.
- Run `systemctl start network-online.target`.
- You can then rebuild without mullvad and reboot.

(https://github.com/NixOS/nixpkgs/issues/314694)
