From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grub: failed to get blkid info
Date: Wed, 07 May 2025 15:06:51 +0000
Message-ID: <404907.c2858972638@nixpkgs.nixlore.dev>
In-Reply-To: <404907@nixpkgs.nixlore.dev>
References: <404907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404907#issuecomment-2858972638
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@XYenon Can you reproduce this with util-linuxMinimal? Try:

`util-linux.override { nlsSupport = false; ncursesSupport = false; systemdSupport = false; }`
