From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch stopped working. "could not find any previously installed systemd-boot (but bootctl doesn't return 1)"
Date: Wed, 27 Dec 2023 00:28:57 +0000
Message-ID: <275365.c1869840915@nixpkgs.nixlore.dev>
In-Reply-To: <275365@nixpkgs.nixlore.dev>
References: <275365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275365#issuecomment-1869840915
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious, I don't have a filesystems./boot variable in my hardware-configuration. Only /boot/efi.

`bootctl --esp-path=/boot/efi status` shows correct output. So it seems like the `/boot` argument might be the problem. Maybe a switch towards /boot/efi was made, but the systemd updater script didn't get the message.
