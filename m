From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Fri, 29 Mar 2024 22:29:52 +0000
Message-ID: <298388.c2027792846@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2027792846
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mschwaig I believe I have fixed the issue (the header file `rocblas.h` is now being installed properly). Would you mind running `nixpkgs-review` when you get a chance? Thanks!

Sure, no problem. I am running it now.

Congrats on getting `llama.cpp` to work. I think my suggestion of using `nix eval` was not that good, because you only get very minimal output that way.

I read a comment on an article recently where someone from AMD left a comment about supporting a wider range of hardware: https://www.phoronix.com/forums/forum/linux-graphics-x-org-drivers/open-source-amd-linux/1446020-amd-preparing-rocm-6-1-for-release-with-new-features?p=1446093#post1446093

That comment makes me think that if we have questions about what ISAs to target, we could also consider contacting someone at AMD and asking.
