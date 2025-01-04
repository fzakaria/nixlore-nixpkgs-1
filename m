From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sat, 04 Jan 2025 23:03:28 +0000
Message-ID: <370949.c2571434283@nixpkgs.nixlore.dev>
In-Reply-To: <370949@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#issuecomment-2571434283
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think one patch, an `autoreconfHook`, and a `NIX_CFLAGS_COMPILE` to silence a warning is too much to ask, over pinning a compiler version that experience suggests will most likely remain pinned for years.

To be honest this attitude makes me want to not bother continuing to spend huge amounts of effort on Nixpkgs compiler upgrades. A Red Hat employee already did the work of writing patches for these issues and upstreaming them en masse for us to benefit from but in Nixpkgs we can’t even do code review to suggest something that takes a handful more lines without getting dismissed?
