From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 10 Sep 2024 12:28:45 +0000
Message-ID: <332699.c2340581170@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#issuecomment-2340581170
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's true that this is a long PR, but it's still a WIP and a lot of parts are expected to be changed frequently. In that regard, reviewing things commit-by-commit might lead to a lot of false points as was the case previously since most suggestions were already fixed in leading commits.

As such, the best way to review this in my opinion is to do it by small chunks instead of doing it all at once.

For example, you can just skim through everything and take note of some small things that you think should be changed. After a few iterations of this, the number of things to fix will surely go down, making the module easier to read through.

Also, to review the things that have been recently changed, you can see the force-push comparison that GitHub provides, which should be less work to read.

Aside from this, is there anything you think will make reviewing this easier? Should I keep another branch with the history intact and post a changelog when force-pushing here, maybe?
