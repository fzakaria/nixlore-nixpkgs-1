From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Thu, 05 Sep 2024 12:06:55 +0000
Message-ID: <319126.c2331351623@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#issuecomment-2331351623
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i use `unl0kr` on my aarch64 Pinephone: hardware which requires me to revert #298332 (i.e. build the kernel with `CONFIG_FB_SIMPLE=y`) to get _any_ output in the initrd. since you're getting display output, and it's only unl0kr that doesn't render, that's _probably_ not the source of the issue, but it could be worth looking in that direction if there's not anything more obvious.

Just had unl0kr v2.0.0 freeze on my system. Looks like we really can't predict what'll happen just yet. Either way, I'll do a PR with the changes done to the unl0kr service by [Electrostasy](https://github.com/Electrostasy).

FYI I have been talking to the BuffyBox devs and Johannes suggests that early video loading may interfere with the framebuffer device and/or its availability.
