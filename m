From: "seachdamh" <seachdamh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Wed, 28 May 2025 21:24:20 +0000
Message-ID: <408631.c2917649411@nixpkgs.nixlore.dev>
In-Reply-To: <408631@nixpkgs.nixlore.dev>
References: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631#issuecomment-2917649411
X-GitHub-Login: seachdamh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mio-19 Ok, sorry for late answer.

I checked on archilux as you ask (systemd based) and gentoo live (openrc) based. In both cases there is problem with my btrfs system ssd disk. It is mountable, but boot show ata revalidation error for disk also btrfs check show a lot errors too when make test.

On 24.11 both: boot ata revalidation error is non-exist and btrfs check (but @mounted filesystem, I don't know if it is important here) is clean and without error.

Main difference for me is btrfs-progs (6.14 in case gentoo and arch and 6.11 in case of nixos 24.11).

Mayby it help in some way.
