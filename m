From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: move IPC path to /run/clash-verge-rev/service.sock for better security
Date: Sat, 28 Jun 2025 06:23:57 +0000
Message-ID: <420530.c3015017992@nixpkgs.nixlore.dev>
In-Reply-To: <420530@nixpkgs.nixlore.dev>
References: <420530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420530#issuecomment-3015017992
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about we place this in /run with [RuntimeDirectory](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=)?

https://0pointer.net/blog/projects/tmp.html
> /run (traditionally /var/run) where privileged daemons can store runtime data, such as communication primitives. This is where your daemon should place its sockets.
