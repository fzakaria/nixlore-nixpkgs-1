From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Sat, 23 Nov 2024 03:54:43 +0000
Message-ID: <356622.c2495282625@nixpkgs.nixlore.dev>
In-Reply-To: <356622@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#issuecomment-2495282625
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest way of doing this is probably a `git reset --soft 8edf06bea5bcbee082df1b7369ff973b91618b8d` please double-check that this is the commit before your first commit

You might have to unstage some things here I currently don't know the exact syntax For that

Then commit the `maintainers: add paschoal`, and then the `pyfa: 2.60.2 -> 2.61.0`

Once your 2 commits are nice and clean, you can `git push --force` to update the history

Please double-check all of what I wrote, I am a bit feverish and am typing this on the phone.
