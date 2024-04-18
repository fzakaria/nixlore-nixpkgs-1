From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bite: init at 0.2.1
Date: Thu, 18 Apr 2024 14:11:59 +0000
Message-ID: <304829.c2063964810@nixpkgs.nixlore.dev>
In-Reply-To: <304829@nixpkgs.nixlore.dev>
References: <304829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304829#issuecomment-2063964810
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> 
> => ./result/bin/bite 
> 
> thread 'main' panicked at src/main.rs:19:37:
> 
> called `Result::unwrap()` on an `Err` value: os error at /build/cargo-vendor-dir/winit-0.29.10/src/platform_impl/linux/wayland/event_loop/mod.rs:81: The wayland library could not be loaded.
> 
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> 
> Aborted (core dumped)
> 
> ```
> 
> Doesn't work on my machine

ahh ty

- is there i can test on while not being on wayland?
