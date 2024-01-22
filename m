From: "CnTeng" <CnTeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.timeout does not work with systemd-boot
Date: Mon, 22 Jan 2024 13:41:05 +0000
Message-ID: <266147.c1904028883@nixpkgs.nixlore.dev>
In-Reply-To: <266147@nixpkgs.nixlore.dev>
References: <266147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266147#issuecomment-1904028883
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got answer from [ArchWiki](https://wiki.archlinux.org/title/systemd-boot)
You should run
```shell
bootctl set-default ""
bootctl set-timeout ""
```
It will clear the UEFI variables.
