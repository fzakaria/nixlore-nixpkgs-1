From: "jr1221" <jr1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jemalloc` (`jemallocator`) C toolchain / compilation issues
Date: Fri, 03 Jan 2025 05:17:56 +0000
Message-ID: <370494.c2568705625@nixpkgs.nixlore.dev>
In-Reply-To: <370494@nixpkgs.nixlore.dev>
References: <370494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370494#issuecomment-2568705625
X-GitHub-Login: jr1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like systemd carries a patch to build on musl, could be related: https://github.com/NixOS/nixpkgs/blob/9a1c9891175d1b78c920c58ed62560547017792c/pkgs/os-specific/linux/systemd/default.nix#L261
