From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jemalloc` (`jemallocator`) C toolchain / compilation issues
Date: Sun, 19 Jan 2025 14:35:59 +0000
Message-ID: <370494.c2600887615@nixpkgs.nixlore.dev>
In-Reply-To: <370494@nixpkgs.nixlore.dev>
References: <370494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370494#issuecomment-2600887615
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to work around this for now by ignoring the error when compiling:

```
env.CFLAGS = "-Wno-error=int-conversion";
```
