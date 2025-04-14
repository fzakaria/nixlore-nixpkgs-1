From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xjobs: 20200726 -> 20250209
Date: Mon, 14 Apr 2025 08:02:29 +0000
Message-ID: <398269.r2763474459@nixpkgs.nixlore.dev>
In-Reply-To: <398269@nixpkgs.nixlore.dev>
References: <398269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398269#pullrequestreview-2763474459
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't build:

```
xjobs> jobctrl.c:259:3: error: call to undeclared function 'kill'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
xjobs>   259 |                 kill(j->pid,sig);
xjobs>       |                 ^
xjobs> 1 error generated.
xjobs> make: *** [Makefile:66: build/jobctrl.o] Error 1
```
