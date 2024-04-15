From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cope: remove
Date: Mon, 15 Apr 2024 11:05:51 +0000
Message-ID: <303596.c2056562666@nixpkgs.nixlore.dev>
In-Reply-To: <303596@nixpkgs.nixlore.dev>
References: <303596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303596#issuecomment-2056562666
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to PR your changes here and add yourself as a maintainer then.

I only skimmed copes sources and considered it worth a removal after having people run against that wall for about the 100th time in the last 12 months, just because cope has been the first result on the web search, CLI search, command-not-found, or nix-index for a given term.

Keeping it the way it was, seemed to be more troublesome than removing it.

Though I really do not know what warnings you are talking about.

I only have seen hard errors with it…

Running a cope-wrapped script always resulted in an error that exactly that command wasn't found.
