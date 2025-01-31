From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_xanmod_latest: Does not track latest version of xanmod kernel
Date: Fri, 31 Jan 2025 00:33:09 +0000
Message-ID: <378159.c2626019630@nixpkgs.nixlore.dev>
In-Reply-To: <378159@nixpkgs.nixlore.dev>
References: <378159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378159#issuecomment-2626019630
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, so what's the long term plan here? `linux_xanmod_latest` tracks main, `linux_xanmod` tracks lts, and `linux_xanmod_stable` is gone?

> and doing `throw` wasn't really a great idea from me

Isn't there some way of having it print a deprecation warning when evaluated to nudge people to switch to one of the other two?
