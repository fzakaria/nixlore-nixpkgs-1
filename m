From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptunnel: init at 0.72
Date: Sun, 18 Feb 2024 08:57:58 +0000
Message-ID: <289636.c1951034366@nixpkgs.nixlore.dev>
In-Reply-To: <289636@nixpkgs.nixlore.dev>
References: <289636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289636#issuecomment-1951034366
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, @a-n-n-a-l-e-e why on darwin I get the error:
```
> gcc -Wall -g `[ -e /usr/include/selinux/selinux.h ] && echo -DHAVE_SELINUX` -c -o ptunnel.o ptunnel.c
> /nix/store/vim1dldm8kflmy639w6ipmafm2sr5cby-bash-5.2p26/bin/bash: line 1: gcc: command not found
```
? gcc should not be already there due to `stdenv.mkDerivation`?
