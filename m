From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.45.2 -> 1.45.4
Date: Thu, 01 Aug 2024 12:57:14 +0000
Message-ID: <329346.c2262974667@nixpkgs.nixlore.dev>
In-Reply-To: <329346@nixpkgs.nixlore.dev>
References: <329346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329346#issuecomment-2262974667
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems aarch64-linux breaks, but it seems to be flaky
```
   Compiling deno v1.45.4 (/build/source/cli)
thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
called `Option::unwrap()` on a `None` value
```
https://logs.ofborg.org/?key=nixos/nixpkgs.329346&attempt_id=1d2189db-2b37-41f6-a4ea-96ac5d7e3e83

@ofborg build deno
