From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peertube: 7.0.1 -> 7.2.1
Date: Mon, 21 Jul 2025 10:47:36 +0000
Message-ID: <397648.c3096178550@nixpkgs.nixlore.dev>
In-Reply-To: <397648@nixpkgs.nixlore.dev>
References: <397648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397648#issuecomment-3096178550
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not fix the peertube crashes on upload for me, `@spawn` is not a system call set that exists (https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#SystemCallFilter=). So adding it doesn't do anything.

Hi,

It's my fault, I based my decision on @natsukagami resolution. I'll look into it.
Thanks for reporting this.

Best Regards
