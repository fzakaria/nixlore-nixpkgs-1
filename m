From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Thu, 04 Apr 2024 21:07:06 +0000
Message-ID: <300313.c2038221929@nixpkgs.nixlore.dev>
In-Reply-To: <300313@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#issuecomment-2038221929
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > very short time
>
> 21 days of active discussion.

\<sigh> @AndersonTorres proposed splitting the PR into two parts along the basis of whether `repository` should be populated from `src` on March 28. @a-n-n-a-l-e-e merged the PR on March 29. That was a very short time to consider and reject that approach.

> > without changing much about their approach
>
> it has been completely rewritten and the semantics have been changed.

The *approach* of deriving this field from `src` hasn't changed.

> > I'd feel better if some more experienced voices were involved
>
> if anyone with relevant experience with stdenv is available in a timely manner, then sure, but i'm not sure that's the case.

This isn't how consensus-driven projects should work. Cooperate and build consensus; don't just rush through what you can get away with because you have more free time than the older hands.
