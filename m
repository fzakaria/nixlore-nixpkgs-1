From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] slskd: 0.21.3 -> 0.21.4
Date: Wed, 02 Oct 2024 22:19:39 +0000
Message-ID: <345785.c2389786823@nixpkgs.nixlore.dev>
In-Reply-To: <345785@nixpkgs.nixlore.dev>
References: <345785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345785#issuecomment-2389786823
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how exactly to troubleshoot this: the exact same derivation (/nix/store/dgfwg97aqgabsncyk8fi00k0px1j0gnh-slskd-0.21.4.drv) builds completely normally with all tests passing on my machine.

Most likely a flakey test. Seems to be good enough for Ofborg now though and it hasn't been replicated in Hydra yet, so this may be good to merge? But I'd recommend disabling the test(s?) responsible here and in master at some point regardless
