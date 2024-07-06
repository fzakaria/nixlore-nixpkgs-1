From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: adjust maxAttachmentSize, clarify documentation
Date: Sat, 06 Jul 2024 19:37:54 +0000
Message-ID: <324617.c2211897525@nixpkgs.nixlore.dev>
In-Reply-To: <324617@nixpkgs.nixlore.dev>
References: <324617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324617#issuecomment-2211897525
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the future I suggest:
> 
>     * Nudge the original PR by asking if anything is blocking its merge. In this case the only review was non-blocking which could either be ignored or fixed by someone who felt strongly enough about it.
> 
>     * If opening a new PR, mention the original author and the other reviewers, in this case @dali99 and @h7x4.
> 
>     * When submitting other's work remember to set author and co-author as appropriate in the commit metadata.
> 
> 
> Regarding the last point I also expect committers to be on the lookout for cases like this.
> 
> You've also gotten comments on this before in #241339 and did it in #325037 (though arguably here _you_ should be co-author and @nyanotech should be author).
> 
> To be clear I don't mind that you fixed this up (thanks!), but proper attribution is important even for small changes like this.
> 
> Additionally (but not nearly as important and nothing we should argue about here): Changing a number from 30% to 37% is arguably not a "significant change" and didn't necessarily warrant a release note entry - it's just a bug-fix.

I think we should also consider a possibility of providing a status update on 7 month old PRs as well, instead of leaving them to rot.
