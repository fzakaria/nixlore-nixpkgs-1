From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: fix darwin build
Date: Sat, 13 Jan 2024 01:19:26 +0000
Message-ID: <280559.c1890232549@nixpkgs.nixlore.dev>
In-Reply-To: <280559@nixpkgs.nixlore.dev>
References: <280559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280559#issuecomment-1890232549
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that ofborg-eval-lib-tests failed to build Nix 2.3.17:

```
error: builder for '/nix/store/al0c9q2xysmf1p5bg6s6iad2nhhpy5p8-nix-2.3.17.drv' failed with exit code 2;
```

Looking at the packages that I touched, I'm guessing it's an unrelated failure.
