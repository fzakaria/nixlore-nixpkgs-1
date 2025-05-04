From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga: 1.8.10 -> 1.8.11
Date: Sun, 04 May 2025 06:05:48 +0000
Message-ID: <404031.c2849029695@nixpkgs.nixlore.dev>
In-Reply-To: <404031@nixpkgs.nixlore.dev>
References: <404031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404031#issuecomment-2849029695
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin fails with

```
Running phase: installPhase
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x648
```

I was not able to reproduce this failure locally, probably some additional hardening on community builders. The update is fine.
