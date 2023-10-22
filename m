From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Sun, 22 Oct 2023 12:21:06 +0000
Message-ID: <262686.c1774079864@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1774079864
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![20231022_20h18m40s_grim](https://github.com/NixOS/nixpkgs/assets/30264485/c7cde134-a2fb-4d99-af8a-81adeeb2007a)

It seams `systemd-run --pty` will hang if no tty is available. Not sure if it's a feature or bug.
