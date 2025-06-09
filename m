From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.0.9 -> 2.0.12
Date: Mon, 09 Jun 2025 22:04:54 +0000
Message-ID: <409742.c2957140212@nixpkgs.nixlore.dev>
In-Reply-To: <409742@nixpkgs.nixlore.dev>
References: <409742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409742#issuecomment-2957140212
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I found a problem regarding the failing test that may be resolved by running `meson compile ux-capsule-tar` before the tests. I've also tried to fix the issue in fwupd. See: [fwupd/firmware-hp#4 (comment)](https://github.com/fwupd/firmware-hp/issues/4#issuecomment-2956603714)

You got the nix build to succeed? Because I applied both https://github.com/fwupd/fwupd/pull/8896 and https://github.com/fwupd/fwupd/pull/8897, but the test still fails for me.
