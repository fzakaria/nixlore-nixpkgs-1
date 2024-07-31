From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add support for devicetree entry
Date: Wed, 31 Jul 2024 17:04:09 +0000
Message-ID: <319422.c2260974440@nixpkgs.nixlore.dev>
In-Reply-To: <319422@nixpkgs.nixlore.dev>
References: <319422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319422#issuecomment-2260974440
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not too much at all, we should be able to use qemu's `dumbdtb` to do it. I'll whip one up
