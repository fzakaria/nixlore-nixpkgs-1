From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtinfo: init at 6.4
Date: Mon, 03 Jun 2024 07:07:09 +0000
Message-ID: <285347.c2144433208@nixpkgs.nixlore.dev>
In-Reply-To: <285347@nixpkgs.nixlore.dev>
References: <285347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285347#issuecomment-2144433208
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libtinfo` is a library certain build of `ncurses` that is distributed by other many distributions. See for example Debian's:

https://packages.debian.org/search?suite=sid&searchon=names&keywords=libtinfo

I encountered the need for this library in https://github.com/NixOS/nixpkgs/pull/279844 that managed to reproduce an `buildFHSEnv` that couldn't get a Nix replacement for a `libtinfo` package.

I asked for your review because this has been sitting here for a while, and you also touched a bit the Nix arguments of this package.
