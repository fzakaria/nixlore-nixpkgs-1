From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkrunfw: 4.0.0-unstable-2024-06-10 -> 4.2.0, libkrun: 1.9.3 -> 1.9.4
Date: Fri, 26 Jul 2024 03:34:39 +0000
Message-ID: <330054.c2251897443@nixpkgs.nixlore.dev>
In-Reply-To: <330054@nixpkgs.nixlore.dev>
References: <330054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330054#issuecomment-2251897443
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No but I forgot to specify it, I got this error after adding it:
```
No IPv4 nameserver available for DHCP
No IPv6 nameserver available for NDP/DHCPv6
DRI driver not from this Mesa build ('24.2.0-devel' vs '24.1.2')
failed to bind extensions
DRI driver not from this Mesa build ('24.2.0-devel' vs '24.1.2')
failed to bind extensions
DRI driver not from this Mesa build ('24.2.0-devel' vs '24.1.2')
failed to bind extensions
thread '<unnamed>' panicked at src/devices/src/virtio/gpu/virtio_gpu.rs:220:14:
Rutabaga initialization failed!: ComponentError(-1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not initialize wayland channel: Operation not supported
sommelier_scope_timer: init wayland channel: 0.000235 seconds
```
