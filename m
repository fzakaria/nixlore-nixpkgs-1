From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix cross for riscv64-linux
Date: Mon, 06 Jan 2025 16:14:56 +0000
Message-ID: <371240.c2573438181@nixpkgs.nixlore.dev>
In-Reply-To: <371240@nixpkgs.nixlore.dev>
References: <371240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371240#issuecomment-2573438181
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh! Looks good to me, but do you have any idea why we don’t seem to have to set `ARCH` to do cross to other architectures?

It's probably just a bug, it's not like riscv is widely used right now...
