From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Thu, 19 Jun 2025 09:32:37 +0000
Message-ID: <416459.c2987414119@nixpkgs.nixlore.dev>
In-Reply-To: <416459@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#issuecomment-2987414119
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question about bypassing branch protection rules is important - but imho not the right place here. I created https://github.com/NixOS/org/issues/130 to discuss this, let's move all of that discussion there.

The team creation is independent of how we end up setting up those rules.

I think the key takeaway from this PR is transparency and visibility. Instead of ~10 review requests, there will now be at most 5 review requests for CI related changes - and it's much clearer from whom to expect feedback now. That's important.

And having a CI team in place will hopefully also help to encourage people to show interest and join the effort, I agree with that @MattSturgeon.
