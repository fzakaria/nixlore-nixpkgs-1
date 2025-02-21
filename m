From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Fri, 21 Feb 2025 22:21:58 +0000
Message-ID: <380046.c2675738677@nixpkgs.nixlore.dev>
In-Reply-To: <380046@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#issuecomment-2675738677
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt @peterablehmann Hi!
Why is this service enabled by default?
```
Version 28708 -> 28709:
  nixos-configuration-reference: +8.1 KiB
  nixos-manual: +21.1 KiB
  nixos-system-a7: 25.05.20250221.087ecd1 → 25.05.20250221.44a5b1b
  routinator: ∅ → 0.14.1, +8164.7 KiB
  routinator.conf: ∅ → ε
  source: +20.8 KiB
  unit-routinator.service: ∅ → ε
<<< /run/booted-system
>>> /run/current-system
```
