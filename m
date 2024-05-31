From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] mastodon: 4.2.8 -> 4.2.9
Date: Fri, 31 May 2024 10:33:15 +0000
Message-ID: <315952.c2141732768@nixpkgs.nixlore.dev>
In-Reply-To: <315952@nixpkgs.nixlore.dev>
References: <315952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315952#issuecomment-2141732768
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apply the security patches by hand (we surely have people upgraded to 4.2.9 now, though).

Sounds tedious, not sure it would be worth the effort, considering that the issues mentioned are all marked as moderate or low severity.

> try to find a condition where to warn/assert, maybe?

I don't really see how we could check for the condition from inside the module.
