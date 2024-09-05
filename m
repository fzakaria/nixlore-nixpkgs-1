From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Thu, 05 Sep 2024 05:42:18 +0000
Message-ID: <319126.c2330647331@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#issuecomment-2330647331
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i use `unl0kr` on my aarch64 Pinephone: hardware which requires me to revert <https://github.com/NixOS/nixpkgs/pull/298332> (i.e. build the kernel with `CONFIG_FB_SIMPLE=y`) to get _any_ output in the initrd. since you're getting display output, and it's only unl0kr that doesn't render, that's _probably_ not the source of the issue, but it could be worth looking in that direction if there's not anything more obvious.
