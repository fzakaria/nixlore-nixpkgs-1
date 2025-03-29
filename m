From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sat, 29 Mar 2025 22:10:49 +0000
Message-ID: <377785.c2764261596@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2764261596
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also one more reason: I want to try whether torch aarch64-linux build with GCC14 on staging is not fixed by some random chance.

> We can worry about ROCm later (isn't it currently broken anyway?).

It is not since the https://github.com/NixOS/nixpkgs/pull/367695 has been merged (it contains torch 2.5.1 fixes too)

> If you really want to target `staging,` I won't oppose it anymore. You are the one helping me the most with this bump!

Let me try this and we'll see. Maybe I will revert back to master.
