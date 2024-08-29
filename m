From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] ffmpeg_4: almost drop
Date: Thu, 29 Aug 2024 15:46:27 +0000
Message-ID: <336401.c2318195746@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401#issuecomment-2318195746
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandro, all of us have been Nixpkgs maintainers for many years. We know how things work around here. It's true that we don't use assignment often (we really should) but if we do, the meaning should be very obvious: The people assigned are responsible for whatever they're assigned to and thereby "own" it. In this case, Emily didn't appear to technically mean to do that but something slightly different but the intention would have been the same.  
If someone else is assigned to some task at your $work, you don't go around and take over their task without asking either, do you?

I think that we should make these rules more explicit for clarity but don't you think it's at least worth *asking* when a situation is, in your opinion, unclear?  

As a maintainer, I feel disregarded here and I regret showing support of restoring your merge privilege a little.

For the record, I generally agree that we should depend on ffmpeg_4 as little as possible but I wouldn't go as far as banning its use in source packages. I'd prefer if people attempted to patch their packages for compat but it shouldn't block the package's inclusion (SHOULD) as I think that, while it's reasonable to *ask* people to patch their package in such a way, you cannot *expect* them to do so. Emily went above and beyond to patch these packages in a way we cannot expect any maintainer to do so IMHO.
