From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix darwin build
Date: Mon, 30 Dec 2024 00:39:27 +0000
Message-ID: <369253.c2564890911@nixpkgs.nixlore.dev>
In-Reply-To: <369253@nixpkgs.nixlore.dev>
References: <369253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369253#issuecomment-2564890911
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
firefox-unwrapped-aarch64-darwin> Running phase: installCheckPhase
firefox-unwrapped-aarch64-darwin> /nix/store/sibhc96gsl9yzsmsx7b8c8b72swvvb2p-stdenv-darwin/setup: line 1734: 64425 Abort trap: 6           "$bindir/firefox" --version
```

on the community builder (m4 cpu) with sandox relaxed.
