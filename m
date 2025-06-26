From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.26.3 -> 2.26.4 [release-24.11]
Date: Thu, 26 Jun 2025 12:10:23 +0000
Message-ID: <420130.c3008267389@nixpkgs.nixlore.dev>
In-Reply-To: <420130@nixpkgs.nixlore.dev>
References: <420130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420130#issuecomment-3008267389
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like CI is broken

```
 >   LD     tests/unit/libutil/libnixutil-tests
       >   AR     src/libexpr-c/libnixexprc.a
       >   LD     src/libexpr/libnixexpr.a
       >   AR     src/libexpr/libnixexpr.a
       >   LD     src/libstore/libnixstore.a
       >   AR     src/libstore/libnixstore.a
       > make: /nix/store/mjhcjikhxps97mq5z54j4gjjfzgmsir5-bash-5.2p37/bin/bash: Argument list too long
       > make: *** [mk/lib.mk:85: src/nix/nix] Error 127
       For full logs, run:
         nix log /nix/store/c0qv1jpwz6k6qpahf994l6qnnrxccck4-nix-static-x86_64-unknown-linux-musl-2.24.14.drv
```
