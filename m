From: "alejandro-colomar" <alejandro-colomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Tue, 16 Apr 2024 00:23:49 +0000
Message-ID: <300797.c2058025710@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2058025710
X-GitHub-Login: alejandro-colomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please try the following branch. It should fix both the _install_(1) and the `$SHELL` issues.
> > https://www.alejandro-colomar.es/src/alx/linux/man-pages/man-pages.git/log/?h=contrib
>
> I tried, but...
>
> > Warning: Potential Security Risk Ahead
> > Firefox detected a potential security threat and did not continue to [www.alejandro-colomar.es](http://www.alejandro-colomar.es). If you visit this site, attackers could try to steal information like your passwords, emails, or credit card details.
>
> Is Jia Tan in your website?

Nope :)  It's documented here: <http://www.alejandro-colomar.es/ssl> (Edit: changed https to http link).  You can verify the SSL certificate against my PGP key.  If you find any issues trusting my SSL cert (maybe I issued it with some unsafe parameters; I'm no SSL expert at all), please let me know.

> What happened to https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/ ?

There's the master branch, but I push changes to my own server before.  Since this change is provisional, waiting for you to test it, I haven't pushed yet to <kernel.org>.  All git commits are PGP-signed, so if the git server is tampered with, the signatures would be broken.
