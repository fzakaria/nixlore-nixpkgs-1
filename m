From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: Remove unnecesary wait from initrdBackdoor
Date: Wed, 27 Mar 2024 03:41:50 +0000
Message-ID: <299395.c2021866884@nixpkgs.nixlore.dev>
In-Reply-To: <299395@nixpkgs.nixlore.dev>
References: <299395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299395#issuecomment-2021866884
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test systemd-initrd-simple systemd-initrd-modprobe systemd-initrd-networkd-ssh systemd-initrd-networkd.basic systemd-initrd-networkd.doFlush systemd-initrd-networkd.dontFlush
