From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 21:05:36 +0000
Message-ID: <388749.c2711833130@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711833130
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The line `--prefix disableHardening ' ' zerocallusedregs` from [here](https://github.com/NixOS/nixpkgs/blob/2af0edcb4992e938724dc7f0135c5f989666e358/pkgs/by-name/de/delve/package.nix#L43) may help

It did not.
16f8134e0d0390c6230e6c286f69d430ed7cf7b7 is still broken
