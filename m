From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 08:05:18 +0000
Message-ID: <305538.rc1597577325@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1597568848@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1597568848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597577325
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/cyrus-cli b/pkgs/by-name/cy/cyrus-imapd/cyrus-cli
> @@ -0,0 +1,77 @@
> +#!/usr/bin/env sh

> > It's from debian cyrus-imapd package originally.
> 
> Hmmmmm... is this script present in packages for other distros and package managers? Having something Debian-specific in Nixpkgs sounds a bit weird to me

Ah...
But this script is so useful that it could be there as the enter of cyrus-imapd management.
Upstream provides a lot of bin files, putting them all in the $PATH is not a good idea for nixos.
