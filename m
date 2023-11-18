From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: use latest shapely
Date: Sat, 18 Nov 2023 12:53:40 +0000
Message-ID: <268277.c1817501364@nixpkgs.nixlore.dev>
In-Reply-To: <268277@nixpkgs.nixlore.dev>
References: <268277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268277#issuecomment-1817501364
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik, thanks for the contribution!

I'm not sure how much to trust kikit's unit tests here. Shapely 2.0 is a big release that [documents a number of breaking changes](https://shapely.readthedocs.io/en/stable/migration.html). I unfortunately don't know enough about kikit to know how to exercise any of its interactions with shapely. Are you a kikit user? Are you able to confirm that things still work after this change?

Perhaps most importantly, what's the purpose of this change? Is the old version of shapely causing a maintenance burden I'm not familiar with? Without more context, it doesn't seem worth the risk to me, especially as we expect all this to disappear someday when upstream drops shapely entirely.
