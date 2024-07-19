From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: Introduce IPv6
Date: Fri, 19 Jul 2024 06:27:43 +0000
Message-ID: <319308.c2238389835@nixpkgs.nixlore.dev>
In-Reply-To: <319308@nixpkgs.nixlore.dev>
References: <319308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319308#issuecomment-2238389835
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge blocks the `nixos-unstable` channel now.  A test started to hang reproducibly ([example log](https://hydra.nixos.org/build/266579247/nixlog/3/tail)), locally e.g.
```bash
nix build -f. nixosTests.systemd-networkd-ipv6-prefix-delegation
```
