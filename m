From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.7.5 -> 7.9.2
Date: Sat, 16 Nov 2024 11:45:56 +0000
Message-ID: <345941.c2480533768@nixpkgs.nixlore.dev>
In-Reply-To: <345941@nixpkgs.nixlore.dev>
References: <345941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941#issuecomment-2480533768
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, to be honest, this PR didn't get nitpicked too much. The author only got "LGTM" and minor fixes. I think this is just an issue with expectations not at the right place, because here, the number of comments and asked changes is still low, from my perception.

I think it's reasonable to expect the changes to be split up in a way that makes **proper** reviewing easy, not hard. \*

I also think it's entirely unreasonable to expand scope here by asking for a move to the finalAttrs pattern. \*\*

I see much less of a problem with "nit-picking", but much more of a problem with "expanding scope". That just happens way too often. I am fine with nit-picking on even small things that might have been changed to something slightly worse than before. If you change it - you better change it in a good way. But asking to change stuff that the author didn't even touch...

---

\* There are more good reasons for splitting up commits properly than just reviewing. What if one part of your commit needs to be reverted, because it broke something? You'd want to be able to revert a commit without reverting all the formatting changes, the good refactors etc. at the same time.

 \*\* Not even considering that "move everything to finalAttrs" is still seen critical by some and hardly a consensus reached by everyone.
