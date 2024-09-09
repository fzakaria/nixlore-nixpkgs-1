From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add version test
Date: Mon, 09 Sep 2024 10:45:14 +0000
Message-ID: <340117.c2337773781@nixpkgs.nixlore.dev>
In-Reply-To: <340117@nixpkgs.nixlore.dev>
References: <340117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340117#issuecomment-2337773781
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > would you like to add this test maybe to the other openjdk{17,21} etc attributes?
> 
> I want, but my plan is to extract first the duplicated parts in `openjdk{17..22}` to a common function.

Hmm OK, so I'll merge this in the meantime. I'm not totally sure that this deduplication is worth it, but feel free to ask me for a review anyway.
