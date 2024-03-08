From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jasper 4.2.1 (unstable)
Date: Fri, 08 Mar 2024 23:22:49 +0000
Message-ID: <294067.c1986558537@nixpkgs.nixlore.dev>
In-Reply-To: <294067@nixpkgs.nixlore.dev>
References: <294067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294067#issuecomment-1986558537
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> okay, so where is the tracking ticket as to when this will show up in 'unstable'? Is there a standard time between merge and availability? Thanks.

You can track it by using the following webapp from Alyssais:

https://nixpk.gs/pr-tracker.html

Enter 293480.

> Might not be helpful, but that's what I did when the error occurred. What else would be useful in a case like this?

This is a bit more complicated, since a well-formed bug report would provide a minimal and accurate procedure in order to allow other people to reproduce the bug.

What you did was merely say "hey I tried to install it on my machine and that appeared on the screen" - but I don' t know the full contents of your config files...

Luckily the error message is clear enough to me, and even more luckily this error was catched before this PR.
