From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exercise-timer: 1.8.1 -> 1.8.2
Date: Sat, 19 Apr 2025 08:25:10 +0000
Message-ID: <399904.c2816607057@nixpkgs.nixlore.dev>
In-Reply-To: <399904@nixpkgs.nixlore.dev>
References: <399904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399904#issuecomment-2816607057
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=> /nix/store/jgm7ib9pr0pdz0iniqwngf058mp2pkdk-exercise-timer-1.8.2/bin/hiit 

thread '<unnamed>' panicked at src/training_timer/audio_player.rs:16:35:
Could not decode WAV: Unrecognized format
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread 'main' panicked at /build/exercise-timer-1.8.2-vendor/relm4-0.9.0/src/component/worker.rs:266:33:
called `Result::unwrap()` on an `Err` value: Ping

thread 'tokio-runtime-worker' panicked at src/training_timer/timer.rs:25:63:
called `Result::unwrap()` on an `Err` value: Tick
```
When starting training
