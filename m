From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sat, 21 Sep 2024 21:28:16 +0000
Message-ID: <341717.c2365326773@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2365326773
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feature removal without deprecation

This is not uncommon, particularly for esoteric options like this.

> Assumption aware and enthusiastic users are the only ones impacted by this

Those who are unaware are exactly those who need to not use it. That's the point of removing it. Those who need it should be aware of what it does, and in that case it's reasonable for it to live out of tree.

> Users are painted as new/inexperienced

No, those are simply the ones we are worried about.

> The problem of bloated closure sizes and the need to reduce them seems to be mostly ignored?

Because this option does not reliably improve this problem. And it's not reasonably possible to fix this, because you can't create an exhaustive overlay encompassing *all possible graphical packages*.
