From: "CallMeLaNN" <CallMeLaNN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 Plasma6 ISO is broken
Date: Sat, 21 Dec 2024 05:40:22 +0000
Message-ID: <363797.c2558009323@nixpkgs.nixlore.dev>
In-Reply-To: <363797@nixpkgs.nixlore.dev>
References: <363797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2558009323
X-GitHub-Login: CallMeLaNN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first time to try NixOS Plasma 6 from the [Download (Plasma Desktop, 64-bit Intel/AMD)](https://channels.nixos.org/nixos-24.11/latest-nixos-plasma6-x86_64-linux.iso) button 3 days ago, I'm looking around to fix my graphic driver, I'm not sure until I found this.

Downloaded this name: nixos-plasma6-24.11.711349.394571358ce8-x86_64-linux.iso

Flash in USB thumbdrive, boot it on an old PC, select "Installer", receive [error message like above](https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2537449061) and then just blank screen with "_" for long time.

CTRL+ALT+F1 to view logs. This are some errors I saw
- [Firmware Bug](https://askubuntu.com/questions/984970/firmware-bug-tsc-deadline-disabled-due-to-errata-what-should-i-do-about-thi) which might not related
- nouveau error with some memory addresses
- spice vdagentd with no data available
