From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbursttools: drop
Date: Thu, 12 Jun 2025 23:40:41 +0000
Message-ID: <416245.c2968451219@nixpkgs.nixlore.dev>
In-Reply-To: <416245@nixpkgs.nixlore.dev>
References: <416245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416245#issuecomment-2968451219
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already had [work around in 2022 to fix build failure](https://github.com/NixOS/nixpkgs/commit/f783fcba13fcc759ce010ae4c6994783f3e806ba):
```
Workaround build failure on -fno-common toolchains like upstream
gcc-10. Otherwise build fails as:

    mipsel-unknown-linux-uclibc-ld: boothandler.o:(.bss+0x8): multiple definition of
      `start_addr'; main.o:(.bss+0x8): first defined here
```
