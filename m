From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] v8: mark vulnerable, move dependents to `nodejs.libv8`
Date: Sat, 08 Jun 2024 21:34:00 +0000
Message-ID: <315851.c2156193017@nixpkgs.nixlore.dev>
In-Reply-To: <315851@nixpkgs.nixlore.dev>
References: <315851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315851#issuecomment-2156193017
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems good! Actually I'm thinking whether we should just remove the v8 package altogether?

It's likely what's going to happen in the long run but we can probably have a "grace period" before the definitive removal.

It leaves the door open if someone wants to step up and start maintaining the package if they have a specific use case not covered with `nodejs`/`nodejs.libv8` (yes I'm optimistic :smile: ).

> I also added a backport label to at least 24.05, feel free to remove in case you think that's wrong.

I think it's good, we don't have many other options for 24.05.
