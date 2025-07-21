From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/peertube: crash on youtubeDL video import
Date: Mon, 21 Jul 2025 11:08:51 +0000
Message-ID: <397475.c3096236398@nixpkgs.nixlore.dev>
In-Reply-To: <397475@nixpkgs.nixlore.dev>
References: <397475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397475#issuecomment-3096236398
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

After rechecking `@spawn` does not exist.
`systemd-analyze syscall-filter @spawn`

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#SystemCallFilter=

Best Regards
