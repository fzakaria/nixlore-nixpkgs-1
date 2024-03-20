From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 20 Mar 2024 09:42:04 +0000
Message-ID: <293838.c2009139962@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2009139962
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Your intention is to allow only eye-candy forges or forge-like sites, and call them a generic and misleading name "repository"
> 
> don't tell me what my intention is.

I don't need - you did it already:

*issue trackers exist outside of the source tree. they are not viewable via a git clone, but **nearly every git forge** links them from the repo page.*

Further, the whole "search engine runs on HTTP, then it can't include non-HTTP links" argument plus the examples about multiple purposes of ~~forges~~ `meta.repositories`... 

> 
> git.kernel.org would certainly qualify for this value, and that doesn't have any of the features you would associate with a typical forge
> 

Then nothing hinders a Gemini link.

> once again: stop telling me what i am trying to do.

Are you targeting general-purpose repositories?

> i don't care about whether a webpage looks good or not. you simply decided that i did and keep asserting that i do every two sentences.

Then a Gemini link is acceptable, correct?

> it's 2024, and the world runs on http.  i'm not really happy about it, but i'm not going to decrease the utility of my metadata fields out of spite.

Allowing Gemini or IPFS links decrease the utility of your metadata fields? How?
