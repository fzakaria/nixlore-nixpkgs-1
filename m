From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.twisted
Date: Mon, 12 Aug 2024 19:04:35 +0000
Message-ID: <332982.c2284718621@nixpkgs.nixlore.dev>
In-Reply-To: <332982@nixpkgs.nixlore.dev>
References: <332982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332982#issuecomment-2284718621
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, my sandbox lines in `/etc/nix/nix.conf` are:
```
  17   │ sandbox = false
  18   │ sandbox-fallback = false
```
and my nix is `2.23.3`.

PS. I'd gladly try to help and fix this issue but I'd need some guidance. I don't know anything about twisted.
There's also [this PR](https://github.com/NixOS/nixpkgs/pull/331793) which somehow builds fine for darwin, but fails for linux 😅 but it's scoped to MUSL
