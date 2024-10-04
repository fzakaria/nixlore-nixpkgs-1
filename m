From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 17.2.5 -> 17.2.7
Date: Fri, 04 Oct 2024 05:58:41 +0000
Message-ID: <342765.c2392882139@nixpkgs.nixlore.dev>
In-Reply-To: <342765@nixpkgs.nixlore.dev>
References: <342765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342765#issuecomment-2392882139
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yayayayaka Can you reproduce that failure reliably on this (or any other) commit? I've only managed once, I believe -- usually the tests appear to pass with just a few (1-2) mentions of the weakmap error before everything _appears_ to start correctly, which leads me to believe it might not even be a new failure from this MR.

I've also opened https://github.com/NixOS/nixpkgs/pull/346343 where I have yet to (locally) reproduce the failure, going on 10 runs, though that feels much the same as what I get here.

I'll do a real deploy of that soon to figure out if the test is just missing something more dire.
