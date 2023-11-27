From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proposal: nixos-stable branch
Date: Mon, 27 Nov 2023 23:00:56 +0000
Message-ID: <266149.c1828769482@nixpkgs.nixlore.dev>
In-Reply-To: <266149@nixpkgs.nixlore.dev>
References: <266149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266149#issuecomment-1828769482
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some alternative ideas to avoid accidentally using an old stable branch past its maintenance period:

* final commit marking it past support after the branch is EoL which adds a trace/warning during evaluation?
* * would need an optout mechanism
* warning in nixos activation script if date is too far in the future?

I think a rolling stable release branch could be useful although I don't know if my usecase is the same as @lizelive's. I run unstable but have a nixpkgs-stable input specifically for a few critical packages like firefox where stable often gets security updates faster than unstable as that branch can be stalled due to brokenness, and having it roll would make sense there.

Trying to avoid people accidentally remaining on an old version seems like a good goal but I don't expect a rolling release branch is the best solution for most users.
