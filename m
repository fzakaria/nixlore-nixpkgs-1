From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Fri, 25 Jul 2025 11:48:24 +0000
Message-ID: <425335.c3117494696@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3117494696
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@dtomvan](https://github.com/dtomvan) do you have the capacity to work on this?

Not sure what to do @gepbird. I pushed a branch on top of yours which seems to have fixed everything. I'll turn it into a PR then. We can look at the new textual release after that, because this fix is more important (and bumping textual itself will have a big blast radius too because it also requires an update to `pygments`, https://github.com/NixOS/nixpkgs/pull/428030). I'm looking into all this right now.

Edit: `oterm` and `discord` build on my branch so I assume it helps quite a bit

> The blast radius is pretty huge, nearly all my host configs stopped working on unstable.

Hm, nothing broke for me. I'm sorry if I messed up your systems...
