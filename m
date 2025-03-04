From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-sim: fix pyav manim breakage
Date: Tue, 04 Mar 2025 07:53:07 +0000
Message-ID: <386603.c2696528734@nixpkgs.nixlore.dev>
In-Reply-To: <386603@nixpkgs.nixlore.dev>
References: <386603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386603#issuecomment-2696528734
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but shouldn't the version be pinned in `manim` instead?

I tried that route but it caused a bunch more issues, and when looking into it, the person that last upgraded manim to the breaking version (iirc) did so knowing it had breakage, and made a similar solution to this for home-assistant.

IF the manim breakage does drag out, yea, would definitely be the better place to solve it, but I'm assuming they'll fix it soon enough to not warrant making too many hotfixes that should be reverted later.
