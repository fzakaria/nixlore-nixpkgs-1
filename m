From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.8.3 -> 1.8.4
Date: Tue, 17 Dec 2024 13:52:11 +0000
Message-ID: <365507.c2548519081@nixpkgs.nixlore.dev>
In-Reply-To: <365507@nixpkgs.nixlore.dev>
References: <365507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365507#issuecomment-2548519081
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe try with `__darwinAllowLocalNetworking = true`.
```
buildPhase completed in 1 minutes 32 seconds
Running phase: checkPhase
fatal: not a git repository (or any of the parent directories): .git
?       github.com/thomiceli/opengist   [no test files]
?       github.com/thomiceli/opengist/internal/actions  [no test files]
?       github.com/thomiceli/opengist/internal/auth     [no test files]
?       github.com/thomiceli/opengist/internal/auth/totp        [no test files]
?       github.com/thomiceli/opengist/internal/auth/webauthn    [no test files]
?       github.com/thomiceli/opengist/internal/cli      [no test files]
?       github.com/thomiceli/opengist/internal/config   [no test files]
?       github.com/thomiceli/opengist/internal/db       [no test files]
ok      github.com/thomiceli/opengist/internal/git      3.363s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        modernc.org/libc@v1.61.2/honnef.co/go/netdb/netdb.go:700 +0x640
FAIL    github.com/thomiceli/opengist/internal/hooks    0.323s
?       github.com/thomiceli/opengist/internal/i18n     [no test files]
?       github.com/thomiceli/opengist/internal/i18n/locales     [no test files]
?       github.com/thomiceli/opengist/internal/index    [no test files]
?       github.com/thomiceli/opengist/internal/memdb    [no test files]
?       github.com/thomiceli/opengist/internal/render   [no test files]
?       github.com/thomiceli/opengist/internal/ssh      [no test files]
?       github.com/thomiceli/opengist/internal/utils    [no test files]
?       github.com/thomiceli/opengist/internal/web      [no test files]
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        modernc.org/libc@v1.61.2/honnef.co/go/netdb/netdb.go:700 +0x640
FAIL    github.com/thomiceli/opengist/internal/web/test 0.363s
?       github.com/thomiceli/opengist/public    [no test files]
?       github.com/thomiceli/opengist/templates [no test files]
FAIL
make: *** [Makefile:76: test] Error 1
```
