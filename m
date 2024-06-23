From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Sun, 23 Jun 2024 16:14:00 +0000
Message-ID: <316536.c2185101787@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2185101787
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ToasterUwU, I just pushed an update that should fix the path issue, now `uc.Chrome()` will default to using the pre-patched and installed binary rather than trying to install a new one, but if the user passes in a driver path it will still use that one. That should be a better solution to the problem. I also did add you as a second maintainer, I do plan to take care of this primarily so I don't anticipate it being any work for you at all, but just in case. Thanks for offering, I appreciate it.

Hopefully the package is working now ! I tested again on my darwin machine with and without passing the path, and looks to be working well. Will test it out on my linux machine today as well.

Thanks again for the feedback and help on making this package better !
