From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pysmartdl: fix tests
Date: Thu, 08 May 2025 00:23:56 +0000
Message-ID: <404507.c2860908918@nixpkgs.nixlore.dev>
In-Reply-To: <404507@nixpkgs.nixlore.dev>
References: <404507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404507#issuecomment-2860908918
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jemand771 Please stick to 72 characters since it's the recommended length that can accommodate `git log` output for 80 character terminals. Unless there's a good reason not to (one reason is when you have to post a URI or a traceback that would be inconvenient to read if wrapped).

I'd suggest taking a look at (the majority of) other commits in the repo and mimic these.

I'm surprised we don't have an official guidance on the length in CONTRIBUTING document. But you may want to check: https://cbea.ms/git-commit/#wrap-72
