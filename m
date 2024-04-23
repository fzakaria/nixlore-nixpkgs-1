From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10 armv6l-linux linux on qemu
Date: Tue, 23 Apr 2024 07:33:55 +0000
Message-ID: <302050.c2071624469@nixpkgs.nixlore.dev>
In-Reply-To: <302050@nixpkgs.nixlore.dev>
References: <302050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302050#issuecomment-2071624469
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes if:

1. It is indeed a qemu bug
2. and qemu is informed about the bug
3. qemu cares about the bug and fixes it

So far all we have is @AlexandreTunstall's  [guess that it is a qemu bug](https://github.com/NixOS/nixpkgs/issues/300550#issuecomment-2032136788), but not enough info to [upstream it to qemu](https://www.qemu.org/contribute/report-a-bug/).

A good first step would be to try to reproduce the bug without nix tooling so that qemu devs can grok it.
