From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for commit title guidelines adherence
Date: Fri, 19 Jan 2024 21:50:07 +0000
Message-ID: <281573.c1901164397@nixpkgs.nixlore.dev>
In-Reply-To: <281573@nixpkgs.nixlore.dev>
References: <281573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281573#issuecomment-1901164397
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before dismissing an idea, we can take a minute.

Sorry I was a bit unclear on that. I strongly believe that we should always have a good reason for making such changes. Imo ofborg automation and a greppable history are actually pretty good reasons, so the `<component>: <message>` format seems good to enforce.

> Also stylistic unification.

I'm really not sure whether that's good enough of a reason to yell at people when they use uppercase instead of lowercase :sweat_smile:.

> I was thinking having a check for `<anything>: <anything>` would be a good first start. This should cover likely >90% of wrong commit titles.

That sounds pretty good to me :)
