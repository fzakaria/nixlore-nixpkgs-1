From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use `EFI/BOOT` and `EFI/BOOT/BOOT$ARCH.EFI` for paths
Date: Sat, 10 Feb 2024 17:45:34 +0000
Message-ID: <287798.c1937080912@nixpkgs.nixlore.dev>
In-Reply-To: <287798@nixpkgs.nixlore.dev>
References: <287798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287798#issuecomment-1937080912
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius It'll be a bit moot if we don't also fix `systemd-boot-builder.py` to use uppercase `EFI`, won't it? It currently has a bunch of paths written with lowercase `efi`.
