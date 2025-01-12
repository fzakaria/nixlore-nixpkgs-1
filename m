From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sun, 12 Jan 2025 08:27:29 +0000
Message-ID: <363992.c2585639597@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-2585639597
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But still doesn't make the fact they left it for 12 days instead of 48-72 hrs or less respondent as requested by the firefox/buildMozillaMach maintainer @mweinelt, read [#363992 (review)](https://github.com/NixOS/nixpkgs/pull/363992#pullrequestreview-2523997020)
> 
> I don't fully agree: it's clear that the developer didn't know about keeping their patches up-to-date with the nightly builds, and it's also clear that once it was shown that releasing on top of an outdated Firefox was both unacceptable and avoidable, they took steps towards making sure it won't happen again. This seems to have been a learning experience for the zen-browser developer, and it shouldn't disqualify zen-browser from inclusion in nixpkgs, _as long as the new process holds up._ Whether it does remains to be seen.

I think there is still a lot of work to do like moving to `buildMozillaMach` & llvm closure to be addressed, but the problem this did happen and I think just personally we shouldn’t ship until stable of the browser because there is still breaking changes and this could in theory happen again or something worse.
