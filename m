From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: clear executable cache after entering chroot
Date: Sun, 15 Dec 2024 07:56:37 +0000
Message-ID: <355269.c2543543192@nixpkgs.nixlore.dev>
In-Reply-To: <355269@nixpkgs.nixlore.dev>
References: <355269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355269#issuecomment-2543543192
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ tom-kuca can you try adding
```sh
. /etc/profile
``` 
right after (or instead of) `hash -r` in that script?
