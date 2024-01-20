From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3altlayout: 0.3 -> 1.1.5
Date: Sat, 20 Jan 2024 23:07:03 +0000
Message-ID: <281959.r1834740777@nixpkgs.nixlore.dev>
In-Reply-To: <281959@nixpkgs.nixlore.dev>
References: <281959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281959#pullrequestreview-1834740777
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, but doesn't run.

Result of `nixpkgs-review pr 281959` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- i3altlayout
- i3altlayout.dist

The error is:
```
Traceback (most recent call last):
  File "/nix/store/nnq0ilgilsjgq6kbnfyx9ia6bpxjgav8-i3altlayout-1.1.2/bin/.i3altlayout-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
TypeError: main() missing 2 required positional arguments: 'spath' and 'ppath'
```
