From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "{citra,yuzuPackages}: remove package"
Date: Wed, 13 Mar 2024 19:12:40 +0000
Message-ID: <295587.c1995446048@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587#issuecomment-1995446048
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...us? We're a distro. We make software compatible with the rest of the package set. That's our job. We patch software all the time.

Please don't quote a small part what I said out of context. I said that of course we can patch, but this has deeper implications them what you said.

> That's all of course if that case were to even materialise. We're talking about a scenario where:
>    1. A deep incompatibility is brought about in an update of a dep that affects yuzu
>    2. Yuzu is the only significant breakage
>    3. Yuzu maintainers are not able to patch around the issue
>    4. Maintainers of the dep somehow decide it's not worth breaking a known abandoned package

Point 1 happens all the time considering we are rolling release distro. Point 2 is irrelevant (Yuzu being the only breakage or part of a bigger breakage is not the issue here, is lacking upstream to help us fixing those issues the actual issue here). Point 3 forgets the how: without the source code we will need to download the source from Hydra, without the Git history, to fix the issue in many cases. Point 4 goes to the point 1, the rolling release part.

> I do not feel like discussing this "argument" about the source being MIA being a critical issue any further. The only "argument" against it I've seen so far is blatant whatboutism.

It is not the only argument, and also is not whatboutism. There are lots of arguments in both this thread and in the removal PR. You may not concur with my or other people arguments, this is fine, but no need to be sarcastic.
