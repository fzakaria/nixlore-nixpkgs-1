From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: add backdoor based on systemd-ssh-proxy & AF_VSOCK
Date: Sun, 11 May 2025 21:06:48 +0000
Message-ID: <392030.c2870198059@nixpkgs.nixlore.dev>
In-Reply-To: <392030@nixpkgs.nixlore.dev>
References: <392030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392030#issuecomment-2870198059
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error on non-interactive tests (which have the new option enabled), after having used the vsock stuff interactively:
```
> qemu-system-x86_64: -device vhost-vsock-pci,guest-cid=3: vhost-vsock: failed to open vhost device: No such file or directory
```

It seems that something got messed up on my system after the interactive test run exited.
