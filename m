From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 16:47:29 +0000
Message-ID: <353158.c2453045170@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2453045170
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it’s questionable whether it will line up with Hydra timing such that a build of the last version will even be cached at all, so I’m not sure optimizing for the second goal makes too much sense.

I'm not too concerned about caching, but even that could work out. It all depends on when the next minor release comes out. Looking at the last minor releases they were always released on a Monday. Surely not tomorrow, that's a fact. My best guess right now would be 11th of November. So update on the 11th, remove on the 13th. That should work out?

In any case I don't think it hurts to wait another week with the removal. A removal doesn't cause any rebuilds.
