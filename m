From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composefs: 1.0.2 -> 1.0.3
Date: Mon, 29 Jan 2024 17:04:14 +0000
Message-ID: <284793.c1915179835@nixpkgs.nixlore.dev>
In-Reply-To: <284793@nixpkgs.nixlore.dev>
References: <284793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284793#issuecomment-1915179835
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> machine # [    8.933153] systemd[1]: Assertion 'close_nointr(fd) != -EBADF' failed at src/basic/fd-util.c:75, function safe_close(). Aborting.
> machine # [    8.934445] systemd[1]: Caught <ABRT>, from our own process.

Looks like systemd is not very happy with these tests on aarch64.
