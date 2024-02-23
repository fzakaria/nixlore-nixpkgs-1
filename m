From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-23.11] forgejo: 1.20.6-1 -> 1.20.6-1-unstable-2024-02-22
Date: Fri, 23 Feb 2024 13:18:06 +0000
Message-ID: <290725.c1961314099@nixpkgs.nixlore.dev>
In-Reply-To: <290725@nixpkgs.nixlore.dev>
References: <290725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290725#issuecomment-1961314099
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will they be releasing a version for 1.20?

No, because 1.20 is more or less EOL (but might still get critical security fixes backported if asked).

Merging just the backport PR to the branch without going through the whole release process was easier and less work for the Forgejo maintainers.
Unclear if 1.20 will get any more backports, or if this is the last one.
The Forgejo teams is, however, now aware how long until our stable channel is truly EOL.

But I see that this was not at all clear from my PR description nor the commit message.
I was just incredibly happy the communication with the Forgejo team was so incredibly great and all, that I must have considered

> after some amazing help from the Forgejo maintainers

to be enough. Which is clearly isn't.

Will try to make this more clear, if something like this happens again :)
