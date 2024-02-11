From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use `EFI/BOOT` and `EFI/BOOT/BOOT$ARCH.EFI` for paths
Date: Sun, 11 Feb 2024 11:52:54 +0000
Message-ID: <287798.c1937636124@nixpkgs.nixlore.dev>
In-Reply-To: <287798@nixpkgs.nixlore.dev>
References: <287798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287798#issuecomment-1937636124
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius It'll be a bit moot if we don't also fix `systemd-boot-builder.py` to use uppercase `EFI`, won't it? It currently has a bunch of paths written with lowercase `efi`.

Well, that's about moving the needle first.
