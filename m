From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Wed, 27 Dec 2023 11:26:30 +0000
Message-ID: <275214.c1870212974@nixpkgs.nixlore.dev>
In-Reply-To: <275214@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#issuecomment-1870212974
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope, upstream has no real interest in that either. There standpoint is for a longer while to just download their older artifacts to build the current version. We could go all the way back like rust but that would be very compute intensive.

I don't understand. Currently only go on musl is built with gccgo. Is there a reason? And it's not as difficult as rust to bootstrap. Go 1.4 is written in C. It can build Go 1.17.3 which can build 1.21.5. The path is short and Go builds very fast.
