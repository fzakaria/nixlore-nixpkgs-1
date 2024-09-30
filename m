From: "kilesduli" <kilesduli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Mon, 30 Sep 2024 14:48:17 +0000
Message-ID: <283813.c2383422668@nixpkgs.nixlore.dev>
In-Reply-To: <283813@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#issuecomment-2383422668
X-GitHub-Login: kilesduli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The latest commits in both the development and main branches don’t have this problem, so I’m hoping the PR can be merged to fix this.
>
> @kilesduli I just noticed you mentioned the latest commits in development and main fix your issue; have you tested that this PR actually fixes your issue? It's pinned to [36cff8d](https://github.com/ahrm/sioyek/commit/36cff8dbec4bebdab441c21d4128e01fb89b4237) on development which is relatively old.

@stephen-huan  I just tested [36cff8](https://github.com/ahrm/sioyek/commit/36cff8dbec4bebdab441c21d4128e01fb89b4237), and it resolved my issue. However, I found new problem. When scrolling through the table of contents by press <down>, the scrolling is not smooth and frames will drop. Additionally, after clicking on a section to jump to it, the screen freezes, and I have to scroll with the mouse wheel to unfreeze.

For me I would prefer to update.
