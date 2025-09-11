From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Thu, 11 Sep 2025 20:47:01 +0000
Message-ID: <267311.c3282581996@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-3282581996
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This definitely needs to go to staging.

Yeah, I'm well aware. There were some tactical reasons to base it on unstable before. Probably not anymore. I've changed the target to staging.

> it's a lot

And it doesn't get any smaller with time. :) The good news is that a big chunk of it consists of pretty simple boilerplate patches to CMake scripts and comments. And the new Nix formatting makes it easier to understand changes despite increasing line churn.

> and maybe we can just get rid of qt5 instead

Although there's only one app that I care about that doesn't have a Qt6 version yet (no, it's pretty much alive), I would still be a sad panda. Browser engines for offline apps don't get any slimmer for no user-facing upside.
