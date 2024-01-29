From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adtool: unbreak it
Date: Mon, 29 Jan 2024 10:11:41 +0000
Message-ID: <278676.c1914369699@nixpkgs.nixlore.dev>
In-Reply-To: <278676@nixpkgs.nixlore.dev>
References: <278676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278676#issuecomment-1914369699
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I’m not convinced that we should revive dead software on unstable unless there’s a very good reason.

Software that still works and is used by someone isn’t really dead IMHO despite the upstream development speed being slow (or not moving at all).

And again, there’s a huge difference between exposing software with known vulnerabilities to a wider audience when run as a network reachable service and using a client that uses a possibly vulnerable component.

> Anyways, forwarded it to security discussion to get some more opinions.

Do you have a link? It’s absolutely a “bigger” and more principled discussion than fixing this specific tool.
