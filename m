From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop settings missing in vesktop menu
Date: Fri, 10 May 2024 22:22:56 +0000
Message-ID: <310227.c2105340138@nixpkgs.nixlore.dev>
In-Reply-To: <310227@nixpkgs.nixlore.dev>
References: <310227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310227#issuecomment-2105340138
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is definitely an issue with the nixpkgs ("system") version of vencord being outdated then
> 
> maybe we should set `withSystemVencord` to `false` by default? it would technically add some wasted space for users that have both discord installed with the vencord override _and_ vesktop, but it can avoid issues like this

I would argue that'd be better. The system Vencord is only updated whenever Ven feels like bumping the version number (which is fairly arbitrary), and with how often Discord makes breaking changes (that can sometimes crash clients, see the whole RoleColorsEverywhere debacle), I personally feel like Nixpkgs is just going to be a bit too slow to catch up. 

Plus, the builtin updater works on a per-commit basis which would make catching up to upstream much easier, at the cost of not having a reproducible pinned version and of course, wasting space if you have both vanilla Discord + Vencord and Vesktop installed, but IMO it's not big enough to cause issues
