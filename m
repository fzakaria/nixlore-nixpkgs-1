From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Wed, 02 Jul 2025 02:49:26 +0000
Message-ID: <420887.c3026164878@nixpkgs.nixlore.dev>
In-Reply-To: <420887@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#issuecomment-3026164878
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is considered "successful", but looks off:

https://github.com/NixOS/nixpkgs/pull/420887/checks?check_run_id=45178521791

> The following builds were skipped because they don't evaluate on x86_64-linux: unicode-paracode.passthru.tests

```
Cannot nix-instantiate `unicode-paracode.passthru.tests` because:
error: attribute 'tests' in selection path 'unicode-paracode.passthru.tests' not found

/nix/store/hqcqrihs4whrzr7cpzi96wxqyr008la1-unicode-3.2-1
```
