From: "thlr1" <thlr1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord crashes after some time - GPU process exited unexpectedly: exit_code=134
Date: Tue, 16 Apr 2024 07:51:39 +0000
Message-ID: <304214.c2058460316@nixpkgs.nixlore.dev>
In-Reply-To: <304214@nixpkgs.nixlore.dev>
References: <304214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304214#issuecomment-2058460316
X-GitHub-Login: thlr1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I should have done that from the start:

11th Gen Intel(R) Core(TM) i7-1165G7 @ 2.80GHz
No GPU
I use qtile with X11

`discord --in-process-gpu --use-gl=desktop`: crashed
`discord --disable-gpu`: crashed
Full logs available here https://gist.github.com/thlr1/37ab08e0cbca25480119039ecbcc3d8f

Disabling hardware acceleration did not work either.

`armcord` with `vencord` seems to work just fine so I will be using that for now thanks :) Also it looks stupidly awesome so there's a good chance I won't go back to the standard client that crashes every other day...

Thanks a lot and best of luck with the bug investigation
