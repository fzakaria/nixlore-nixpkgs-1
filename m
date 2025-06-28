From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tplay: 0.6.0 -> 0.6.3
Date: Sat, 28 Jun 2025 04:34:49 +0000
Message-ID: <420683.c3014941324@nixpkgs.nixlore.dev>
In-Reply-To: <420683@nixpkgs.nixlore.dev>
References: <420683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420683#issuecomment-3014941324
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have:
* submitted a patch upstream: https://github.com/maxcurzi/tplay/pull/62
* it fixes test compilation, ironically ones we skip anyway
* I've applied this patch (github pr->commit patch url)
* I've removed `doCheck` though I think we actually ignore all the tests

I think it's good to go as-is. I'll drop the patch and re-bump if upstream merges/releases.
