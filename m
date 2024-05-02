From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] blanket: 0.6.0 -> 0.7.0
Date: Thu, 02 May 2024 00:04:36 +0000
Message-ID: <308159.c2089314696@nixpkgs.nixlore.dev>
In-Reply-To: <308159@nixpkgs.nixlore.dev>
References: <308159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308159#issuecomment-2089314696
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only responding because of the direct ping, however since my work on the Gnome 46 update I have [left](https://github.com/NixOS/nixpkgs/pull/307171) in protest. It's unclear to me whether the latest board statement will yet lead to meaningful changes, so I'd request you don't ask further assistance of me. Sorry for that not being clear in the Gnome 46 PR itself.

@JohnRTitor @afh please don't target this to `gnome-46`, that branch was merged into staging already (but not in a way that is marked the github PR as merged). You can probably retarget this to `staging-next`, or just wait until that lands in `master`.

@NovaViper this PR won't build on top of current `master` as it depends on newer versions of most likely libadwaita and gtk. Those are already in `staging-next`.
