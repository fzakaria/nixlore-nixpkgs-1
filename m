From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dir man page missing XDG user dir names
Date: Tue, 26 Mar 2024 06:59:01 +0000
Message-ID: <299081.c2019524421@nixpkgs.nixlore.dev>
In-Reply-To: <299081@nixpkgs.nixlore.dev>
References: <299081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299081#issuecomment-2019524421
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's due to the borked formatting of the manpage itself:

I'd rather suspect that our parser is non-standard, since other places have generated correct man pages: [1](https://man.archlinux.org/man/xdg-user-dir.1.en), [2](https://manpages.ubuntu.com/manpages/trusty/man1/xdg-user-dir.1.html), [3](https://www.man.page/1/xdg-user-dir).
