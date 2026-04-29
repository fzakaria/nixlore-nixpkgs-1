From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should we enforce `passthru.tests` to be an attrset (and not a list)?
Date: Wed, 29 Apr 2026 05:05:01 +0000
Message-ID: <290492.c4340952978@nixpkgs.nixlore.dev>
In-Reply-To: <290492@nixpkgs.nixlore.dev>
References: <290492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290492#issuecomment-4340952978
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A quick search for `tests = [` in `*.nix` seems to confirm this - none of the results look like `passthru` contents. But I'm not sure how you'd enforce this.

I agree it'd be nice to enforce `passthru.tests` to be an attrset. I modified a bit the title of the issue to reflect that.
