From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.1.2 -> 9.2.0
Date: Thu, 19 Dec 2024 10:38:17 +0000
Message-ID: <366483.c2553379477@nixpkgs.nixlore.dev>
In-Reply-To: <366483@nixpkgs.nixlore.dev>
References: <366483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366483#issuecomment-2553379477
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg test cage cagebreak cloud-init-hostname cloud-init mtp os-prober sway systemd-initrd-luks-fido2 tinywl virtualbox
> 
> (Usually I'd also test phosh but it's [currently broken](https://github.com/nixos/nixpkgs/pull/361026#issuecomment-2551832703).)

@alyssais such a precise list of packages to test, is it worth adding it to `qemu.passthru.tests` ?
