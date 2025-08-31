From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: 1.26.5 -> 1.28.2
Date: Sun, 31 Aug 2025 21:29:22 +0000
Message-ID: <424072.c3240427345@nixpkgs.nixlore.dev>
In-Reply-To: <424072@nixpkgs.nixlore.dev>
References: <424072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424072#issuecomment-3240427345
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424072`
Commit: `c50cd439af7080d5edf33cc004ddc67acc51ce92`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- verapdf
```
error: hash mismatch in fixed-output derivation '/nix/store/igbm5d622j33y6ljb6mlcdq0lxqc8p9c-verapdf-1.28.2-maven-deps.drv':
        likely URL: (unknown)
         specified: sha256-EAcwrPT9wU+JdLSyCR0nQ4zPosQDEZlO6xv0NPz7iU4=
            got:    sha256-9vXHFt7r7YgQKOi80ESJyovRfNOpOPiJPy7ktQIVVNI=
```
