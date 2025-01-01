From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hiddify-app: incorrect license
Date: Wed, 01 Jan 2025 01:26:39 +0000
Message-ID: <369727.c2566790596@nixpkgs.nixlore.dev>
In-Reply-To: <369727@nixpkgs.nixlore.dev>
References: <369727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369727#issuecomment-2566790596
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are those clowns doing? Did they not even read their own license? The GPLv3 specifically gives any licensee the right to *remove any term that the authors have added to the GPLv3's original terms*:

> If the Program as you received it, or any part of it, contains a notice stating that it is governed by this License along with a term that is a further restriction, you may remove that term.

For all we care, we could just treat it as GPLv3 and ignore any of their terms except those explicitly permitted by the GPLv3 which are the attribution and trademark clauses. The other ones are either void or can be stripped at will. Even the trademark clause is overbearing as I don't think a UI by itself can be trademarked.

The only thing we really need to care about is whether we're allowed to use their trademark but their license only places restriction on publishing in "app stores". You could argue Nixpkgs isn't one because there's nothing to buy here but you could also interpret it more generally as a place of software distribution which we are.  
In that case we wouldn't be allowed to distribute it with the "hiddify" trademark at all; no matter what. This is the case for any proprietary app though and it's usually tolerated as long as we don't meaningfully modify it. I'm not aware of any case where that has caused issues before.

Typically for OSS projects, I think we should strive to comply with reasonable requests w.r.t. trademarks and we've done so before with e.g. Firefox or inochi-creator but for such clownery that blatantly attempts to go against the spirit of OSS, I'd rather just not and wait for them to make a move because that'd be some *really* bad press for them.

IANAL.
