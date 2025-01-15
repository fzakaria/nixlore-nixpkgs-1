From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-player: init at unstable-2025-01-14
Date: Wed, 15 Jan 2025 14:42:48 +0000
Message-ID: <373897.c2593046935@nixpkgs.nixlore.dev>
In-Reply-To: <373897@nixpkgs.nixlore.dev>
References: <373897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373897#issuecomment-2593046935
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373897`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cosmic-player
- parlay
- terraform-providers.keycloak

I get the following error when trying to run:
```
thread 'main' panicked at /build/cosmic-player-1.0.0-alpha.5.1-vendor/iced_winit-0.12.0/src/application.rs:211:10:
Create event loop: Os(OsError { line: 81, file: "/build/cosmic-player-1.0.0-alpha.5.1-vendor/winit-0.29.10/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) })
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: iced_winit::application::run
   4: cosmic_player::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
