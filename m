From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Mon, 11 Nov 2024 18:02:48 +0000
Message-ID: <354513.c2468750010@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-2468750010
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding @Frontear's comment, I love NixOs, but there are many cases where the "nix way" is just not practical.

The way I see it, a Linux distribution is a tool that is good for a job. Sometimes a tool just isn't suitable for a job, and that's okay.

To me `nix-ld` in its current state provides a reasonable compromise between following "the nix way" and still providing some utility where "the nix way" is more of a curse than a benefit. However the ideal solution would always be proper packaging of binaries.

> Or maybe to manually hardcode a large list of common libraries if it's too hard to do? Steam could indeed be a good starting point.

I feel like this could end up as a bikeshedding exercise where people argue over what the common libraries to be included are.
