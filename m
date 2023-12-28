From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm repl: "elm: freeHaskellFunctionPtr: not for me, guv!"
Date: Thu, 28 Dec 2023 10:18:59 +0000
Message-ID: <277156.c1871027408@nixpkgs.nixlore.dev>
In-Reply-To: <277156@nixpkgs.nixlore.dev>
References: <277156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277156#issuecomment-1871027408
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just going to open this issue as well. For the time being, a lazy workaround for this annoying output is
```elm repl 2> >(sed -e '/freeHaskellFunctionPtr/,+1d' >&2)```
