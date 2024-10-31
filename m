From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-builder: 0.101.0 -> 0.112.0
Date: Thu, 31 Oct 2024 08:05:31 +0000
Message-ID: <350795.r2407306009@nixpkgs.nixlore.dev>
In-Reply-To: <350795@nixpkgs.nixlore.dev>
References: <350795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350795#pullrequestreview-2407306009
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Still fails to build when rebased on master
```
--- FAIL: TestReplaceStatementsAreComplete (0.02s)
    main_test.go:469:
                Error Trace:    /build/source/cmd/builder/internal/builder/main_test.go:469
                Error:          Received unexpected error:
                                failed to update go.mod: go subcommand failed with args '[mod tidy -compat=1.22]': exit status 1, error message: go: github.com/knadh/koanf/maps@v0.1.1: module lookup disabled by GOPROXY=off
                Test:           TestReplaceStatementsAreComplete
FAIL
FAIL    go.opentelemetry.io/collector/cmd/builder/internal/builder      0.093s
FAIL
```
