From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.parity70: mark non-free
Date: Mon, 06 Nov 2023 23:28:37 +0000
Message-ID: <265873.c1797025572@nixpkgs.nixlore.dev>
In-Reply-To: <265873@nixpkgs.nixlore.dev>
References: <265873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265873#issuecomment-1797025572
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really want to take on that task for ourselves, rather than deferring it to the experts?

I agree that is better to stick to widely-accepted standards, however that same standard also states:

> These tests are not the final word either: some other tricky bit of nonfreeness might be invented which is not covered by any of our current tests, or something might fail a test as it is currently worded but still be determined to be free software.

So, we are currently in an indeterminate state on whether this would be either free or non-free software since Debian hasn't made that determination anyways. :/

Going more directly to the 4 software freedoms as per FSF (if prefered over OSI) I believe Parity does provide the 4 software freedoms both in spirit and as written.

Also disclosure I forgot about: I have developed parity licensed code. (none of which is currently packaged in nixpkgs afaik) but should make that known regardless.
