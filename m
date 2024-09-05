From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtv-dl: init at 0.23.25
Date: Thu, 05 Sep 2024 12:51:05 +0000
Message-ID: <270215.c2331575396@nixpkgs.nixlore.dev>
In-Reply-To: <270215@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215#issuecomment-2331575396
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks you for your review. I integrated the requested changes and would appreciate a re-review.

I also had to update the package version and some of its dependencies to get deps to resolve.

FYI: I played around with getting some unit tests to run, but they require ruff as a python-module which, AFAIK, has not been packaged (only the rust binary part has) in nixpkgs yet and adding that felt let too big of a rabbit hole in this context.
