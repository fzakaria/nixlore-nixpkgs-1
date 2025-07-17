From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Thu, 17 Jul 2025 19:49:57 +0000
Message-ID: <420888.c3085282086@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3085282086
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tpwrules
> 
> The latest version of Uboot has upstream support and it looks like asahi-uboot won't be required (I'm currently writing this from my MBA which booted via uboot 2025.7). Unless there's an issue with this current basic implementation, I don't see any reason to block this PR as it only prevents further work from being submitted.

Mainline U-Boot is still missing 14 commits, see https://github.com/AsahiLinux/u-boot/commits/asahi/. I don't think we should ship something missing these in nixpkgs, it might cause more confusion.
