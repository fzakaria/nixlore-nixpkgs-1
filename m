From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpdk: 24.07 -> 25.03
Date: Mon, 28 Apr 2025 06:59:41 +0000
Message-ID: <400621.c2834170292@nixpkgs.nixlore.dev>
In-Reply-To: <400621@nixpkgs.nixlore.dev>
References: <400621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400621#issuecomment-2834170292
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. At least spdk fails to build, so the revert was needed:
```
┃        > dpdk_governor.c:14:10: fatal error: rte_power.h: No such file or directory
┃        >    14 | #include <rte_power.h>
┃        >       |          ^~~~~~~~~~~~~
```
