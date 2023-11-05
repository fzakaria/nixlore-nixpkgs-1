From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: 4.2.0 -> 4.4.0
Date: Sun, 05 Nov 2023 13:59:29 +0000
Message-ID: <265651.c1793745980@nixpkgs.nixlore.dev>
In-Reply-To: <265651@nixpkgs.nixlore.dev>
References: <265651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265651#issuecomment-1793745980
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so there is a bunch blocking this:

- https://github.com/whitequark/libfx2/issues/11 (libfx2, fx2 python package, glasgow)
- sigrok-firmware-fx2lafw
  - Needed fixes to fx2lib (https://github.com/djmuhlestein/fx2lib/pull/36) and to actual source code.
  - I am not sure how likely it is that sigrok-firmware-fx2lafw will get a new release anytime soon.
  - There is still my PR #259629 which contains the fixes.

See also: https://sourceforge.net/p/sdcc/mailman/sdcc-devel/thread/CAGjSPUDLCihL71_fv0Px4Ws_sa4E21Pq6yF0%2B6MSsecUFf-c1g%40mail.gmail.com/#msg37851015
