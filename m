From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Wed, 14 May 2025 17:16:27 +0000
Message-ID: <404045.c2880975942@nixpkgs.nixlore.dev>
In-Reply-To: <404045@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#issuecomment-2880975942
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping, and apologies for being so slow to review this!

I'm hoping I'll have time to properly review it this weekend.
I do like the idea of having declarative addons, and at a skim of the diff, it all looks quite clean.

By the way, have you checked with upstream as to whether they'd be okay taking a patch to add something like `ANKI_ADDONS`? It seems like the sorta thing they might take, and it would be nice if we didn't have to carry a patch forever.
