From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: 3.2.12 -> 3.2.14
Date: Sun, 18 May 2025 16:17:22 +0000
Message-ID: <407485.c2889078900@nixpkgs.nixlore.dev>
In-Reply-To: <407485@nixpkgs.nixlore.dev>
References: <407485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407485#issuecomment-2889078900
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The merge base here is awkward. For the future, you might want to consider `git merge-base origin/master origin/staging` to get a state that is easier to review. This works for packages that are relatively slow-moving like SDL, where you don't have to expect merge conflicts from using an old merge base.
> 
> Upstream release notes are supposedly non-breaking, so i'll be adding the backport tag. I did not review all upstream commits, there is way too many of those.
> 
> I did confirm `sdl3-*` and `sdl2-compat` still build.

I didn't know that, thanks
