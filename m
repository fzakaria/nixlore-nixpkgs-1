From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ukmm: 0.11.1 -> 0.12.1
Date: Sat, 13 Jul 2024 15:26:26 +0000
Message-ID: <325139.c2226957458@nixpkgs.nixlore.dev>
In-Reply-To: <325139@nixpkgs.nixlore.dev>
References: <325139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325139#issuecomment-2226957458
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to run for me (I'm on x11)
```
$  results/ukmm/bin/ukmm 
thread 'main' panicked at /build/cargo-vendor-dir/xkbcommon-dl-0.4.2/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
An unrecoverable error occured. Error details: Library libxkbcommon-x11.so could not be loaded.
```
