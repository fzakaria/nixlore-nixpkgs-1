From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttysvr: init at 0.3.3
Date: Mon, 07 Oct 2024 20:28:18 +0000
Message-ID: <347166.c2397829752@nixpkgs.nixlore.dev>
In-Reply-To: <347166@nixpkgs.nixlore.dev>
References: <347166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347166#issuecomment-2397829752
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Builds but does not run; don't have time to troubleshoot it right now)

```
thread 'main' panicked at /build/ttysvr-0.3.0-vendor.tar.gz/bevy_winit/src/lib.rs:132:14:
Failed to build event loop: NotSupported(NotSupportedError)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

(...and the issue's fairly weird since it's *supposed to* render to a terminal...
 ...why is `winit` failing? it shouldn't even need a window?)
