From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: 1.8.0 -> 1.8.2 (fixed nix build)
Date: Wed, 23 Apr 2025 19:43:19 +0000
Message-ID: <401156.c2825347441@nixpkgs.nixlore.dev>
In-Reply-To: <401156@nixpkgs.nixlore.dev>
References: <401156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401156#issuecomment-2825347441
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disabled tbb because the windows build broke. I would like the windows build to work with 25.05 stable.

@Ericson2314 I re-enabled TBB because I was under the impression that the only reason the MinGW builds broke was because of the compiler check (which was removed in https://github.com/BLAKE3-team/BLAKE3/pull/468).

Is that not the case?

> @silvanshade Can you try `fetchpatch` ing some of your recent changes and testing the Windows and FreeBSD builds?

I will try. Can you also verify if you get a chance, just to have an extra point of reference?

> https://github.com/uxlfoundation/oneTBB/pull/1696 Also would be good to get this in.

Should I make a new PR adding this to the local patches for the time being?
