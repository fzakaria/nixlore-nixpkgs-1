From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icewm: 3.7.1 -> 3.7.3
Date: Wed, 09 Apr 2025 07:30:27 +0000
Message-ID: <393398.c2788631432@nixpkgs.nixlore.dev>
In-Reply-To: <393398@nixpkgs.nixlore.dev>
References: <393398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393398#issuecomment-2788631432
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/c8cd81426f45942bb2906d5ed2fe21d2f19d95b7) to fix the recent merge conflict caused by https://github.com/NixOS/nixpkgs/pull/396749 and https://github.com/NixOS/nixpkgs/pull/397016 .  Inspired by those pull requests, I also added a commit that converts `rev` to `tag` just for IceWM.

All "Things done" from PR text are still valid, the tests in particluar still pass.  Also, I ensured that fetching via `tag` yields the same source hashes: I changed them and then compared the "got:" hash in the error message with the original one.
