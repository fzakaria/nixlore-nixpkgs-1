From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: drop 4.16
Date: Sun, 08 Sep 2024 23:16:16 +0000
Message-ID: <340609.c2336857932@nixpkgs.nixlore.dev>
In-Reply-To: <340609@nixpkgs.nixlore.dev>
References: <340609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340609#issuecomment-2336857932
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally think that dropping 4.16 without message would be acceptable in this case, as it has only been in the tree for a month, and has not really been in a state where users can directly use it without getting deep into the weeds in that time; I would strongly suspect that anyone putting in the work to use such an experimental feature would not choose to start by using a version that was a few months from deprecation, and would be savvy enough to find out why this happened even if they did.

That does indeed make a lot of sense. Altered the PR to just delete 4.16 entirely.

> Does Xen have a regular release/deprecation schedule that means they’ll always be deprecating a version shortly after our November releases?

Xen's schedule is anything but regular, unfortunately.
