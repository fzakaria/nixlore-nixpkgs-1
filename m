From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking/keepalived: do not emit `unicastPeers` when there are none
Date: Fri, 16 Feb 2024 22:40:05 +0000
Message-ID: <280405.c1949435885@nixpkgs.nixlore.dev>
In-Reply-To: <280405@nixpkgs.nixlore.dev>
References: <280405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280405#issuecomment-1949435885
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`maintainers` at top level fails to eval as:

```
$ nix build --no-link -f. nixosTests.keepalived
error:
   error: function 'makeTest' called with unexpected argument 'maintainers'
```

Proposed the eval fix as:
- https://github.com/NixOS/nixpkgs/pull/289397
