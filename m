From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Tue, 20 Aug 2024 15:47:40 +0000
Message-ID: <265771.c2299179712@nixpkgs.nixlore.dev>
In-Reply-To: <265771@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#issuecomment-2299179712
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://logs.ofborg.org/?key=nixos/nixpkgs.265771&attempt_id=bde630f1-1931-4a8d-8363-547092134b86
> 
> ```
> error: linker `aarch64-linux-gnu-gcc` not found
>   |
>   = note: No such file or directory (os error 2)
> error: could not compile `serde` (build script) due to 1 previous error
> ```

Fixed :3 
Was caused by this:
https://github.com/SpikeHD/Dorion/blob/7c55c5cf32c1c9f8235a63c2c60b0ae764b07843/.cargo/config.toml#L5
This is the issue btw: https://github.com/NixOS/nixpkgs/issues/145726
