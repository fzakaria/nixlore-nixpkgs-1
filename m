From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited number of Nextcloud apps available
Date: Wed, 05 Feb 2025 09:36:42 +0000
Message-ID: <332780.c2636209441@nixpkgs.nixlore.dev>
In-Reply-To: <332780@nixpkgs.nixlore.dev>
References: <332780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332780#issuecomment-2636209441
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like I said we are limited to apps that use SPDX license identifiers, so it will be almost none at the moment and I would assume that the overall adoption will be very slow.

I missed that part before, apologies!
Nonetheless I'd make sure to not add >20 apps per "batch" (just in case the adoption is quicker than expected).

So, we'd effectively need some tooling that adds (in batches) apps to our `apps.json` that are
* not there already
* have an spdx license specifier
* don't require additional packaging (i.e. manual audit)

Now, if nobody speaks up, I'm fine with that.
For me this has a rather low priority though given that I'm packed with a few other things. Would you be interested in doing that? Happy to help, of course.
