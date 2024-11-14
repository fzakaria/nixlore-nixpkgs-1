From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use `EFI/BOOT` and `EFI/BOOT/BOOT$ARCH.EFI` for paths
Date: Thu, 14 Nov 2024 04:58:29 +0000
Message-ID: <287798.c2475417956@nixpkgs.nixlore.dev>
In-Reply-To: <287798@nixpkgs.nixlore.dev>
References: <287798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287798#issuecomment-2475417956
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@641i130 It's not likely a single issue. This PR was specifically for the issue of case sensitive firmwares. There's an infinite number of ways that grub can fail to start your kernel. If you can provide more details, a new issue would be appropriate.
