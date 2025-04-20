From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: make extensible
Date: Sun, 20 Apr 2025 15:02:15 +0000
Message-ID: <391695.c2817206533@nixpkgs.nixlore.dev>
In-Reply-To: <391695@nixpkgs.nixlore.dev>
References: <391695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391695#issuecomment-2817206533
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In terms of code comments, I see you've introduced references to variables via `self`, but also done `with self;` - was your intent to drop the `with self;`?

Yeah so I had to do `self.` in certain spots because `with self;` didn't always work. This caused eval failures.

> The other obvious missing thing is examples of its use. Could you add a doc for it or something? The commit message and the PR body would also be a good places to put such a thing.

Sounds good, not sure where to put it into the stdenv documentation heh.
