From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Tue, 20 Aug 2024 14:53:13 +0000
Message-ID: <335342.c2299059240@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2299059240
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no clue about the state of affairs here. But wasn’t there a reason this didn’t happen before? Is this reason gone now?

Last time, I updated, I broke a NixOS test called `misc.nix` that was also a channel blocker and it was also an important regression test for nix. Since this was a non-obvious error, we moved this now out in nix-misc.nix and add this to passthru.tests of nix.
