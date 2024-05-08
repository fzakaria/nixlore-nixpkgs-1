From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy fails to build on platform riscv64
Date: Wed, 08 May 2024 17:13:09 +0000
Message-ID: <310067.c2101040708@nixpkgs.nixlore.dev>
In-Reply-To: <310067@nixpkgs.nixlore.dev>
References: <310067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310067#issuecomment-2101040708
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(please fill out more parts of the bug report template next time)

---

> caddy-riscv64-unknown-linux-gnu-2.7.6/bin/caddy: cannot execute binary file: Exec format error

https://github.com/NixOS/nixpkgs/blob/b211b392b8486ee79df6cdfb1157ad2133427a29/pkgs/servers/caddy/default.nix#L46-L52

Assuming this is `pkgsCross.riscv64.caddy`, likely an instance of #308283.

Pinging maintainers: @Br1ght0ne @emilylange @techknowlogick
