From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: 1.14.0 -> 1.18.0
Date: Sun, 08 Dec 2024 17:18:45 +0000
Message-ID: <359269.c2526270680@nixpkgs.nixlore.dev>
In-Reply-To: <359269@nixpkgs.nixlore.dev>
References: <359269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359269#issuecomment-2526270680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build on aarch64-darwin fails with:

```
       > Running phase: installPhase
       > panic: open /etc/protocols: operation not permitted
       >
       > goroutine 1 [running]:
       > modernc.org/libc/honnef.co/go/netdb.init.0()
       >     modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x6f3
       > panic: open /etc/protocols: operation not permitted
       >
       > goroutine 1 [running]:
       > modernc.org/libc/honnef.co/go/netdb.init.0()
       >    modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x6f3
       > panic: open /etc/protocols: operation not permitted
       >
       > goroutine 1 [running]:
       > modernc.org/libc/honnef.co/go/netdb.init.0()
       >    modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x6f3
       > installShellCompletion: installed shell completion file `/nix/store/hk1vwqc5kfiaml5amc0z62bgsf9c3p27-syft-1.17.0/share/bash-completion/completions/syft.bash' does not exist or has zero size
```
