From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Wed, 02 Jul 2025 21:40:00 +0000
Message-ID: <315337.c3029398258@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-3029398258
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't people already do that?

It's not spelled out anywhere explicitly, and it at least took me a bit before it dawned on me. And I was not alone, seeing as every now and then I get as push-back during review to the tune of "we're not using finalAttrs here anyway so it is not needed". _(Rarely do I consider those nits blocking anyway, so I usually just go ahead and merge)_

> I don't really like the word "migrate" which seems one is superior than another deprecated one,

I very much agree with the sentiment. "migrate" was worded from the imagined drive-by contributors point of view. That wording communicates what I imaged their state of mind and motivation to be.
