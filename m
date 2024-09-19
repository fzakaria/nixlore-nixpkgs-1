From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runme: 3.0.2 -> 3.7.1
Date: Thu, 19 Sep 2024 19:23:53 +0000
Message-ID: <342152.c2362010841@nixpkgs.nixlore.dev>
In-Reply-To: <342152@nixpkgs.nixlore.dev>
References: <342152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342152#issuecomment-2362010841
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342152` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- runme
```
runme> Running phase: checkPhase
runme> --- FAIL: TestRunme (0.00s)
runme>     --- FAIL: TestRunme/version (0.03s)
runme>         testscript.go:558: > exec runme --version
runme>             [stdout]
runme>             runme version 0.0.0 (unknown) on unknown
runme>             > stdout '^runme version (?:[3-9]\d*|2\.\d+\.\d+|2\.0\.\d+|2\.0\.0)'
runme>             FAIL: testdata/script/version.txtar:2: no match for `^runme version (?:[3-9]\d*|2\.\d+\.\d+|2\.0\.\d+|2\.0\.0)` found in stdout
runme>             > ! stderr .
runme>
runme> --- FAIL: TestRunmeFlags (0.00s)
runme>     --- FAIL: TestRunmeFlags/fmt (0.03s)
runme>         testscript.go:558: > env SHELL=/bin/bash
runme>             > exec runme fmt --write
runme>             > cmp README-FORMATTED.md README.md
runme>             diff README-FORMATTED.md README.md
runme>             --- README-FORMATTED.md
runme>             +++ README.md
runme>             @@ -1,7 +1,7 @@
runme>              ---
runme>              runme:
runme>                id: 01HMEC2Y9ZGB0EFGE6TT201V0N
runme>             -  version: v2.2
runme>             +  version: v2.0
runme>              ---
runme>
runme>              ## Fenced codeblock without language
runme>
runme>             FAIL: testdata/flags/fmt.txtar:3: README-FORMATTED.md and README.md differ
runme>             > ! stderr .
runme>
runme> FAIL
runme> FAIL	github.com/stateful/runme/v3	13.736s
runme> FAIL
```
