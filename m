From: "diegobfernandez" <diegobfernandez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Thu, 12 Dec 2024 17:39:22 +0000
Message-ID: <347792.c2539597074@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2539597074
X-GitHub-Login: diegobfernandez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine for me but I get this error when running it (on Asahi Linux):
```
❯ muvm bash
thread 'gpu worker' panicked at src/devices/src/virtio/gpu/virtio_gpu.rs:240:14:
Rutabaga initialization failed!: ComponentError(-1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Error: No such file or directory (os error 2)
```
