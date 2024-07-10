From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.pip-chill: init at 1.0.3
Date: Wed, 10 Jul 2024 18:24:13 +0000
Message-ID: <325625.c2221167927@nixpkgs.nixlore.dev>
In-Reply-To: <325625@nixpkgs.nixlore.dev>
References: <325625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325625#issuecomment-2221167927
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please **only** add to the body of commit message:

> Release: https://github.com/rbanffy/pip-chill/releases/tag/v1.0.3

Yes, the URL, not actual contents of upstream changelog.
You could mention other things you did as well, but not from the upstream POV, but from Nix package POV, things done to the package.

Please understand, this is a simple detail, and it is annoying for you to receive such a tiny feedback, and for me to give you such a tiny feedback, and you might wonder why I'm insisting on such detail, it is to establish a pattern to be followed in all of your PRs. It's in the [documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). This facilitates review, since reviewers and users (you also) can just click on link and go to upstream and check things as necessary.

Thanks for your understanding.
