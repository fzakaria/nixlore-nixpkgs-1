From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Mon, 20 May 2024 13:22:50 +0000
Message-ID: <312811.c2120454430@nixpkgs.nixlore.dev>
In-Reply-To: <312811@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#issuecomment-2120454430
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean upstream it?

Yes

> In that case, I would not be opposed to instead replacing the upstream Makefile, if you think that would be simpler or easier to maintain.

I'd be in favour of that. But also if we're upstreaming a patch, we'll want to switch to `fetchpatch`, and it's safer to avoid trying to impose cmake (or anything) on people...

If you need time to choose but you're committed to following up on this, I can merge the current PR as a temporary fix
