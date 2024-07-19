From: "l2dy" <l2dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: 0.9.5 -> 0.9.12
Date: Fri, 19 Jul 2024 01:02:11 +0000
Message-ID: <328224.c2237829494@nixpkgs.nixlore.dev>
In-Reply-To: <328224@nixpkgs.nixlore.dev>
References: <328224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328224#issuecomment-2237829494
X-GitHub-Login: l2dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really hate to see more vendored Cargo.lock.... #327063

I don't like it either. Do you have an alternative solution for this error?

```
ERROR: The Cargo.lock contains git dependencies

This is currently not supported in the fixed-output derivation fetcher.
Use cargoLock.lockFile / importCargoLock instead.
```
