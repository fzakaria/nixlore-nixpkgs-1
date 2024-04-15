From: "alejandro-colomar" <alejandro-colomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Mon, 15 Apr 2024 22:45:39 +0000
Message-ID: <300797.c2057937334@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2057937334
X-GitHub-Login: alejandro-colomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would you mind reporting any other inconveniences that you may be suffering or patching in the Linux man-pages, and which you'd like to be fixed upstream?
> 
> Simple Makefiles are not actually simple. This is a pretty big inconvenience. :)

If you can point to specific inconveniences of this Makefile, such as non-standard behavior, I may be able to help.

I know my simple makefiles are actually not that simple.  But I still consider them simpler (and more useful) than the alternatives.  We agree to disagree here.  :)
Still, I'm willing to help to make any inconveniences in them less inconvenient, if possible.  I recently reorganized them to be easier to understand.

> > Also, would you mind reporting a bug to your install(1) vendor? I don't think I'm doing anything unreasonable by installing /dev/stdin.
> 
> Not all the world's a cookie-cutter GNU/Linux. Why do you think it's a bug?

Because why would a pipe be a problem for installing?  Just create the file, suck the input file in a loop, and write to file what you get from the input file (in this case the input pipe).

> 
> Note this error message comes from GNU coreutils, not Apple.

Hmm, more reason to fix the bug.  At least we don't need to convince the fruit store.
