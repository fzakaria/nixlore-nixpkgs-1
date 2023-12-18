From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages_5: disallow further version upgrades, fixup links
Date: Mon, 18 Dec 2023 16:49:31 +0000
Message-ID: <274980.c1861031513@nixpkgs.nixlore.dev>
In-Reply-To: <274980@nixpkgs.nixlore.dev>
References: <274980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274980#issuecomment-1861031513
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM, but should this `broken` criteria be added to each package, or would it make sense to somehow apply it to the whole package set?

Applying mass breakage is something I'm planning for ``rocmPackages_6``, which I will, when time allows, backport to ``rocmPackages_5``.

This is more of a quick and dirty transitory fix for the transition to ``rocmPackages_6``.
