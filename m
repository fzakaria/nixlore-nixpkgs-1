From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuv: disable flaky darwin test and enable some tests on x64 darwin
Date: Wed, 11 Dec 2024 20:07:53 +0000
Message-ID: <364055.c2537004545@nixpkgs.nixlore.dev>
In-Reply-To: <364055@nixpkgs.nixlore.dev>
References: <364055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364055#issuecomment-2537004545
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reported upstream?

quite a number of tests seem quite unreliable and there are something like 50 tests disabled with a comment.
```
    # Sometimes: timeout (no output), failed uv_listen. Someone
          # should report these failures to libuv team. There tests should
          # be much more robust.
```

I don't want to volunteer to be the libuv maintainer at this time but perhaps will circle back at some point.
