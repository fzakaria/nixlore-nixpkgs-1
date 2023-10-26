From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Thu, 26 Oct 2023 19:35:09 +0000
Message-ID: <261266.c1781782656@nixpkgs.nixlore.dev>
In-Reply-To: <261266@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#issuecomment-1781782656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know that octodns itself at least can be

But does anyone actually do that? Does upstream advertise that as a feature?

> Would this be a blocker for you or is this just a preference?

The package set moves fast and breaks things. There is no possibility to override anything when inside the python package set. That's why applications commonly live outside the package set.

For me this is a blocker, because I don't want that kind of application breakage within the package set, because it creates unresolvable constraints.
