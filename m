From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 0.7.0 -> 0.16.1
Date: Wed, 13 Dec 2023 01:33:53 +0000
Message-ID: <273865.c1853125911@nixpkgs.nixlore.dev>
In-Reply-To: <273865@nixpkgs.nixlore.dev>
References: <273865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273865#issuecomment-1853125911
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC @NixOS/golang, especially if you can get the test to run correctly. I'm not the biggest Gopher so I'm not sure how to handle the following error. Comaintainers are also very welcome. `passthru.updateScript` would also be good to add.

```
Running phase: checkPhase
--- FAIL: Test (0.31s)
    --- FAIL: Test/testdata/filterflag.txtar (0.01s)
        --- FAIL: Test/testdata/filterflag.txtar/L3 (0.01s)
            deadcode_test.go:117: deadcode failed: exit status 1 (stderr=deadcode: Load: err: exit status 1: stderr: go: -mod may only be set to readonly when in workspace mode, but it is set>
                        Remove the -mod flag to use the default readonly value,
                        or set GOWORK=off to disable workspace mode.
                )
FAIL
FAIL    golang.org/x/tools/cmd/deadcode 0.870s
FAIL
```
