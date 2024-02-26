From: "IlyaNiklyaev" <IlyaNiklyaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [Backport release-23.11] cuda-modules
Date: Mon, 26 Feb 2024 14:24:25 +0000
Message-ID: <272784.c1964268132@nixpkgs.nixlore.dev>
In-Reply-To: <272784@nixpkgs.nixlore.dev>
References: <272784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272784#issuecomment-1964268132
X-GitHub-Login: IlyaNiklyaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi 👋 
Our team is interested in this backport to land stable channel 🙂 Yes, we target both jetsons and x86 and we're not ready to switch to unstable.
At the moment we have this PR as a patch over `nixos-23.11`, and it works just fine as we can see (for both x86 and jetson). The only issue is cross-build (`buildPlatform` `x86_64`, `hostPlatform` - `aarch64`, both linux) : I guess we need some additional fixes from `master`, right now I'm trying to figure out the right set of commits.

to @ConnorBaker  we can definitely help with testing if you have some specific tests to check before this PR can be merged.
