From: "dechnik" <dechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: maubot (assertion error)
Date: Fri, 08 Dec 2023 10:22:08 +0000
Message-ID: <272627.c1846918847@nixpkgs.nixlore.dev>
In-Reply-To: <272627@nixpkgs.nixlore.dev>
References: <272627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272627#issuecomment-1846918847
X-GitHub-Login: dechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i disabled assertions just to test it out and got error during build
```
building the system configuration...
maubot-with-plugins> /nix/store/hf289rfdc9hawzjfsi3gsqzq7fhmzd5l-xyz.maubot.rss-0.3.2/nix-support:
maubot-with-plugins> propagated-build-inputs: /nix/store/rw8zixk85w853j0m4mwxdw7pq5876v1b-python3.11-maubot-0.4.2/nix-support/propagated-build-inputs
maubot-with-plugins> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 8: syntax error near unexpected token `)'
error: builder for '/nix/store/zd65zgs8hwm8sh1brq67r25cmikarj75-maubot-with-plugins-0.4.2.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/pd8bbxc03q5fdykm3lyaz1z6hgnkz7yx-unit-maubot.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jl5w776l5wrpcilz8ybjpmskjm71807h-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b9cxh5vdj4qqla1y1p2yfgbivpbbcrzk-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rq3z8kigqvqhrxqhljl9cvjmhzp0ihzb-nixos-system-tolek-24.05.20231201.91050ea.drv' failed to build
```
