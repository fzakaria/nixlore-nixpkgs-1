From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loupe: argument list too long (error 7)
Date: Wed, 12 Jun 2024 15:20:54 +0000
Message-ID: <319321.c2163311246@nixpkgs.nixlore.dev>
In-Reply-To: <319321@nixpkgs.nixlore.dev>
References: <319321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319321#issuecomment-2163311246
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, can you try without --seccomp 19?

```
thread 'main' panicked at /build/glycin-loaders-1.0.1/vendor/glycin-utils/src/instruction_handler.rs:38:14:
Failed to create private DBus connection: InputOutput(Os { code: 88, kind: Uncategorized, message: "Socket operation on non-socket" })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
