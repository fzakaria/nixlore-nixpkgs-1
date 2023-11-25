From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: fix console crash
Date: Sat, 25 Nov 2023 07:48:10 +0000
Message-ID: <269587.c1826246620@nixpkgs.nixlore.dev>
In-Reply-To: <269587@nixpkgs.nixlore.dev>
References: <269587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269587#issuecomment-1826246620
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > to see the error on current master.
> 
> not seeing it, maybe because i'm on sway (wayland)?
> 
> also not when building veracrypt from `master` directly, or veracrypt 1.26.7 on top of `master`

Thats strange. For me it worked on `unstable` and the error is reproducible on `master` (and fixed with this PR).

I am using KDE currently. Maybe you're right and the DM plays a role here

EDIT: Upstream reported the error on wayland, too: https://github.com/wxWidgets/wxWidgets/issues/24081#issue-2008768011
