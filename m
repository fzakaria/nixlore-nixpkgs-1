From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: adjust maxAttachmentSize, clarify documentation
Date: Sat, 06 Jul 2024 15:57:03 +0000
Message-ID: <324617.c2211804494@nixpkgs.nixlore.dev>
In-Reply-To: <324617@nixpkgs.nixlore.dev>
References: <324617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324617#issuecomment-2211804494
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nudge the original PR by asking if anything is blocking its merge. In this case the only review was non-blocking which could either be ignored or fixed by someone who felt strongly enough about it.

I assumed the PR to be abandoned, I'll keep this in mind in the future!

> When submitting other's work remember to set author and co-author as appropriate in the commit metadata.

I had thought passing `--author` with your name and email would solve the problem there. Didn't realize it was missing until your comment, my apologies.

> Additionally (but not nearly as important and nothing we should argue about here): Changing a number from 30% to 37% is arguably not a "significant change" and didn't necessarily warrant a release note entry - it's just a bug-fix.

I think this does warrant a changelog entry for those surprised by the change, it's not breaking nor significant but the new behaviour is confusing.

> You've also gotten comments on this before in #241339 and did it in #325037 (though arguably here you should be co-author and @nyanotech should be author).

In the case of #241339, we were communicating with neoney over Discord and me taking over the PR was intended - or rather, requested. For #325037, I still have time to change so I will change the author and co-author.
