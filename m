From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impala: init at 0.1.1
Date: Thu, 13 Jun 2024 22:15:07 +0000
Message-ID: <319553.c2166881869@nixpkgs.nixlore.dev>
In-Reply-To: <319553@nixpkgs.nixlore.dev>
References: <319553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319553#issuecomment-2166881869
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tool needs a better error handling...

```
[nix-shell:~/.cache/nixpkgs-review/pr-319553]$ impala
thread 'main' panicked at /build/impala-0.1.1-vendor.tar.gz/iwdrs/src/session.rs:35:56:
called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name net.connman.iwd was not provided by any .service files"), Msg { type: Error, serial: 3, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 2, body: Signature("s"), fds: [] })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
