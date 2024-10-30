From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-builder: 0.101.0 -> 0.112.0
Date: Wed, 30 Oct 2024 22:00:26 +0000
Message-ID: <350795.r2406428273@nixpkgs.nixlore.dev>
In-Reply-To: <350795@nixpkgs.nixlore.dev>
References: <350795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350795#pullrequestreview-2406428273
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails
```
--- FAIL: TestReplaceStatementsAreComplete (0.02s)
    main_test.go:469:
                Error Trace:    /build/source/cmd/builder/internal/builder/main_test.go:469
                Error:          Received unexpected error:
                                failed to update go.mod: go subcommand failed with args '[mod tidy -compat=1.22]': exit status 1, error message: go: github.com/knadh/koanf/providers/confmap@v0.1.0: reading file:///nix/store/sfb5rm8182fjzfray23n61jwyq6vbf6k-ocb-0.112.0-go-modules/github.com/knadh/koanf/providers/confmap/@v/v0.1.0.mod: no such file or directory
                Test:           TestReplaceStatementsAreComplete
FAIL
FAIL    go.opentelemetry.io/collector/cmd/builder/internal/builder      0.100s
FAIL
```
