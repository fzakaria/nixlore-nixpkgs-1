From: "bptato" <bptato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chawan: `mancha -k` doesn't find results
Date: Sun, 06 Oct 2024 10:10:08 +0000
Message-ID: <346082.c2395378930@nixpkgs.nixlore.dev>
In-Reply-To: <346082@nixpkgs.nixlore.dev>
References: <346082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346082#issuecomment-2395378930
X-GitHub-Login: bptato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. But doesn't that mean that `man cha` with the system man still
won't work?

At least I remember OpenBSD's `man` wouldn't find man pages in their
default installation directory, so I had to adjust MANPREFIX
manually. Perhaps this is a similar case?
