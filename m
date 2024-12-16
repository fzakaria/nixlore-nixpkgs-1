From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: improved grub and media config
Date: Mon, 16 Dec 2024 14:42:57 +0000
Message-ID: <279994.c2545812012@nixpkgs.nixlore.dev>
In-Reply-To: <279994@nixpkgs.nixlore.dev>
References: <279994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279994#issuecomment-2545812012
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you say redundant do you mean it's possible to write to the [El Torito boot catalog](https://wiki.osdev.org/El-Torito) with just `isoImage.contents`? How?

It's already handled by https://github.com/NixOS/nixpkgs/blob/3ee96dbd19fe1487a6c987b88963081c699e7309/nixos/lib/make-iso9660-image.sh and it's unrelated to the grub/syslinux menu entries so I'm no sure what you mean.

> Just a question what to expose so it makes most sense. Any ideas appreciated.

I think it makes sense to be able to change the names of menu entries and kernel command lines without having to deal with the kernel/initrd details needlessly.
