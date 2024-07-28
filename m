From: "agj" <agj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Sun, 28 Jul 2024 15:06:43 +0000
Message-ID: <327653.c2254550051@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2254550051
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build again, but no luck, although I get [a different output](https://gist.github.com/agj/eece6e40b61293b73ddc8fba5da5aaaf). Looks like a libuv build issue.

```
[0;31mFAIL[m: test/run-tests
[0;31m======================================================[m
[0;31m1 of 1 test failed[m
[0;31mPlease report to https://github.com/libuv/libuv/issues[m
[0;31m======================================================[m
make[1]: *** [Makefile:5647: check-TESTS] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.48.0.drv-0/source'
make: *** [Makefile:5912: check-am] Error 2
```
