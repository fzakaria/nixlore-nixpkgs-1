From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: move IPC path to /run/clash-verge-rev/service.sock for better security
Date: Sat, 28 Jun 2025 05:09:02 +0000
Message-ID: <420530.c3014970633@nixpkgs.nixlore.dev>
In-Reply-To: <420530@nixpkgs.nixlore.dev>
References: <420530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420530#issuecomment-3014970633
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AF_UNIX and RestrictNamespaces is for creating IPC ProtectSystem=strict and ProtectTmp prevent it from operation under /tmp
>
> ges please briefly describe the package or provide a link to its homepage.
> -->

->

> AF_UNIX and RestrictNamespaces is for creating IPC
> ProtectSystem=strict and ProtectTmp prevent it from operation under /tmp

Also, https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html
> if ProtectSystem= is set to "strict" and PrivateTmp= is enabled, then /tmp/ and /var/tmp/ will be writable

Does the program try to write to /tmp?  If so shouldn't it be allowed to do that?
