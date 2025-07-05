From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: fix app bundle on darwin
Date: Sat, 05 Jul 2025 12:48:23 +0000
Message-ID: <422657.r2990003318@nixpkgs.nixlore.dev>
In-Reply-To: <422657@nixpkgs.nixlore.dev>
References: <422657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422657#pullrequestreview-2990003318
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I tested locally on `x86_64-darwin`.

I can run the application like this now, no errors:
```
./result/dbeaver-bin-x86-64-darwin/bin/dbeaver # works
./result/dbeaver-bin-x86-64-darwin/Applications/dbeaver.app/Contents/MacOS/dbeaver # works
open ./result/dbeaver-bin-x86-64-darwin/Applications/dbeaver.app # works
```

I'm running a GitHub action so that the aarch64-darwin build will be run too, it will take a little while.

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
