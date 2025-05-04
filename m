From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sefenbu: init at unstable-2025-04-24
Date: Sun, 04 May 2025 19:31:49 +0000
Message-ID: <401568.r2813545333@nixpkgs.nixlore.dev>
In-Reply-To: <401568@nixpkgs.nixlore.dev>
References: <401568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401568#pullrequestreview-2813545333
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
thread 'main' panicked at /build/sefenbu-unstable-2025-04-24-vendor/bevy_winit-0.15.2/src/lib.rs:142:14:
Failed to build event loop: Os(OsError { line: 787, file: "/build/sefenbu-unstable-2025-04-24-vendor/winit-0.30.9/src/platform_impl/linux/mod.rs", error: XNotSupported(LibraryOpenError(OpenError { kind: Library, detail: "opening library failed (libX11.so.6: cannot open shared object file: No such file or directory); opening library failed (libX11.so: cannot open shared object file: No such file or directory)" })) })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
