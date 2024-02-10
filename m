From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sttr: init at 0.2.18
Date: Sat, 10 Feb 2024 13:54:44 +0000
Message-ID: <287757.r1873675434@nixpkgs.nixlore.dev>
In-Reply-To: <287757@nixpkgs.nixlore.dev>
References: <287757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287757#pullrequestreview-1873675434
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 287757` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sttr
```
┏━ 1 Errors:
┃ error: hash mismatch in fixed-output derivation '/nix/store/9j4xzfmb7c1g8hrrdhgcx171m74w8z7m-source.drv':
┃          specified: sha256-i+NwzDVitZOyiEO9M4HahWa9kaDQRBH4uksAG/MMLRU=
┃             got:    sha256-zZ9zrKUbrRaYQrlUtjOZLfEuiaqp/yyXpOlDspBJbSQ=
```
