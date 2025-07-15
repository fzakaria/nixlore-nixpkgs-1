From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnuradio
Date: Tue, 15 Jul 2025 16:36:17 +0000
Message-ID: <425465.c3074360785@nixpkgs.nixlore.dev>
In-Reply-To: <425465@nixpkgs.nixlore.dev>
References: <425465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425465#issuecomment-3074360785
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has been fixed somewhere between the current nixpkgs-unstable and master branches, specifically 52d200b8c0eaa53cff81a16b3fee0e4301dcdd7a.

Build succeeds in current master branch:

```
$ git rev-parse HEAD
dab3a6e781554f965bde3def0aa2fda4eb8f1708
$ nix-build -A gnuradio
/nix/store/dqmgzi2lrgm3f03az3035x9iz1y6yzr4-gnuradio-wrapped-3.10.12.0
```

So the next channel update should fix it.
