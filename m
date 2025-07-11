From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comma: 1.9.0 -> 2.0.0
Date: Fri, 11 Jul 2025 11:32:33 +0000
Message-ID: <424287.c3061922451@nixpkgs.nixlore.dev>
In-Reply-To: <424287@nixpkgs.nixlore.dev>
References: <424287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424287#issuecomment-3061922451
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-424287]$ RUST_LOG=debug ./results/comma-aarch64-darwin/bin/comma ls
[2025-07-11T11:32:23Z DEBUG comma::cache] creating new cache instance
[2025-07-11T11:32:23Z DEBUG comma::cache] querying cache entry for command 'ls'
[2025-07-11T11:32:23Z DEBUG comma] found path in cache for command 'ls': /nix/store/d6dyqg58aqzn3krmkzm8q0q6b9g93kg2-uutils-coreutils-0.1.0/bin/ls
attrs.nix  logs	nixpkgs  report.json  report.md  results
```

Looking good!
