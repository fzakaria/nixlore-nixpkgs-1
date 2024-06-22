From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Sat, 22 Jun 2024 21:35:02 +0000
Message-ID: <316536.c2184197553@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2184197553
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ToasterUwU Yea I agree, I definitely don't love the hardcoded path either..... I was trying to figure out a way to make the package work without patching the Python code in the package itself, since that adds some maintenance to keep it "in-sync" with the upstream. However, I think you're right in that patching the Python package would be better than forcing a certain way of using it.

Let me work on it over the next couple days and see if I can edit the way it searches for the package, I know it already does something along the lines of searching in `$PATH`, but not sure how well that would work with a Nix shell. I like the idea of defaulting to the package-installed `chromedriver` binary if nothing is given.

Thanks for the feedback, will work on that and hopefully have a better version of this package out in some time !
