From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] beets: 2.0.0 -> 2.2.0
Date: Sun, 24 Nov 2024 21:40:04 +0000
Message-ID: <358086.c2496248625@nixpkgs.nixlore.dev>
In-Reply-To: <358086@nixpkgs.nixlore.dev>
References: <358086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358086#issuecomment-2496248625
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Thanks for the review!  I'm working on addressing those changes.  

> And the rest of the PR is really only an update to `beets-{,un}stable`, so can be squashed to 2 commit

What about the changes to `beetsPackages.copyartifacts` to make its tests work with 2.1.0?  Since that's technically a separate package, I would think those changes should still follow the commit convention, thus requiring a separate commit beginning with `beetsPackages.copyartifacts `.
