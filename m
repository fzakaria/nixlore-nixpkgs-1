From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.astropy: apply patch removing the usage of polyfill.io
Date: Sun, 30 Jun 2024 20:36:09 +0000
Message-ID: <323595.c2198747783@nixpkgs.nixlore.dev>
In-Reply-To: <323595@nixpkgs.nixlore.dev>
References: <323595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323595#issuecomment-2198747783
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK the version bump 6.0.1 -> 6.1.1 was done on `staging-next`. I'm really not sure about that flakey test, and I'd prefer to add it in a separate commit anyway, so I opened https://github.com/NixOS/nixpkgs/pull/323658 instead, which will also avoid merge conflicts with the [upcoming `staging-next` merge](https://github.com/NixOS/nixpkgs/pull/322145). I hope you won't mind I'll close this. Your commit was cherry-picked into #323658.
