From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use `EFI/BOOT` and `EFI/BOOT/BOOT$ARCH.EFI` for paths
Date: Sat, 10 Feb 2024 22:42:34 +0000
Message-ID: <287798.c1937321180@nixpkgs.nixlore.dev>
In-Reply-To: <287798@nixpkgs.nixlore.dev>
References: <287798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287798#issuecomment-1937321180
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's another distinct issue, but not necessarily a problem... It depends on how the platform firmware acts with the EFI vars added when systemd-boot will be installed.
