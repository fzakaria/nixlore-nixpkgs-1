From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: Regression for syscall filters
Date: Thu, 27 Feb 2025 21:27:09 +0000
Message-ID: <385603.c2689148362@nixpkgs.nixlore.dev>
In-Reply-To: <385603@nixpkgs.nixlore.dev>
References: <385603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385603#issuecomment-2689148362
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not super familliar with syscall filtering but from reading up on it, it seems:
`SysCallFilter=~${syscalls}` is considered bad practice:
https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#:~:text=Generally%2C%20allow%2Dlisting%20system%20calls%20(rather%20than%20deny%2Dlisting)%20is%20the%20safer%20mode%20of%20operation.
