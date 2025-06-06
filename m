From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 12:23:29 +0000
Message-ID: <414472.r2904734451@nixpkgs.nixlore.dev>
In-Reply-To: <414472@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#pullrequestreview-2904734451
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm generally onboard with the goal and approach :+1:
The VM test could be done here, in a followup or maybe not at all. I don't think dropping libdecor from the closure is feasible on linux given the stance of gtk, unless of course we resort to patching it to dlopen a magical `/run` path like graphics does. That however makes it way less usable on FHS distros
