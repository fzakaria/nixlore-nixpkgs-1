From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: fix darwin and LLVM 19 build
Date: Mon, 27 Jan 2025 13:29:10 +0000
Message-ID: <374591.c2615766895@nixpkgs.nixlore.dev>
In-Reply-To: <374591@nixpkgs.nixlore.dev>
References: <374591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374591#issuecomment-2615766895
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > seems better to just backport the fix from [mysql/mysql-server@3a51d7f](https://github.com/mysql/mysql-server/commit/3a51d7fca76e02257f5c42b6a4fc0c5426bf0421) (if it applies)
> 
> It does not. The commit is targeted at mysql 9.2 and I haven't found a simiar one targeting 8.0.
> 
> The implemented `my_char_traits.h` is not present in `8.0` and I doubt they will backport it. Even for `8.4` we had to rely on a 3rd party patch from FreeBSD (https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=280695)

bummer -- the freebsd libc++ patches can be buggy.
