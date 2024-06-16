From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sourcehut.git: permission issues for `fcgiwrap` after upgrading to 24.05
Date: Sun, 16 Jun 2024 00:00:37 +0000
Message-ID: <317865.c2170979050@nixpkgs.nixlore.dev>
In-Reply-To: <317865@nixpkgs.nixlore.dev>
References: <317865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317865#issuecomment-2170979050
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we might even be able to achieve the same result through environment variables alone (see the ["Protected configuration" paragraph of the `git-config` manual](https://git-scm.com/docs/git-config#_protected_configuration)), but I'm not sure how `fcgiwrap` manages to pass them around to its scripts.

And sorry if I didn't provide a PR immediately, @christoph-heiss, and I know I still have to review your other modification, but I have been caught into some other business that has kept me away from my Nixpkgs duties for the past couple of weeks. Sorry...
