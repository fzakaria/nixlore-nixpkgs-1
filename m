From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_12.digimend
Date: Thu, 10 Apr 2025 04:59:02 +0000
Message-ID: <363873.c2791560960@nixpkgs.nixlore.dev>
In-Reply-To: <363873@nixpkgs.nixlore.dev>
References: <363873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363873#issuecomment-2791560960
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the comment above there are nonetheless still tablets that are not supported by mainline kernel or udev-hid-bpf. Furthermore, udev-hid-bpf isn't even packaged in nixpkgs. It seems pretty weird to say that "There is no reason to use Digimend drivers nowadays, unless you are on an ancient kernel" when to do so some users would need to figure out udev-hid-bpf, possibly even write an eBPF program just so they can use their hardware that worked with digimend.
