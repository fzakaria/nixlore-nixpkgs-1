From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep-tree: 0.20.3 -> 0.23.0
Date: Sat, 27 Jul 2024 15:57:07 +0000
Message-ID: <329589.c2254185485@nixpkgs.nixlore.dev>
In-Reply-To: <329589@nixpkgs.nixlore.dev>
References: <329589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329589#issuecomment-2254185485
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from x86_64-darwin ofborg builder:

```
--- FAIL: TestParser_parseExports_IsCached (0.01s)
    exports_test.go:74: 
                Error Trace:    /private/tmp/nix-build-dep-tree-0.23.0.drv-0/source/internal/language/exports_test.go:74
                Error:          "9" is not greater than "10"
                Test:           TestParser_parseExports_IsCached
```

https://logs.ofborg.org/?key=nixos/nixpkgs.329589&attempt_id=ff960f79-5e09-4a54-8b50-347fd50fda72
