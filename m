From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Wed, 20 Nov 2024 20:19:16 +0000
Message-ID: <350645.c2489469212@nixpkgs.nixlore.dev>
In-Reply-To: <350645@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#issuecomment-2489469212
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pyrox0 Do you have any thoughts on how to organize all the various bluesky services that will end up using the same build logic? I spent some time reworking the `atproto-goat` package to build all the upstream bluesky packages in the Go code (due to upstream's language specific monorepos such as https://github.com/bluesky-social/indigo/). Don't know what this group thinks about how to approach packaging the entire ecosystem - there's going to be lots of code duplication and rebuilding for users who want to build the entire fleet of bluesky packages / services. On the other hand, folks who just want to build one of the bluesky packages (either in the Go code, or the Node code) might want things separate into discrete packages. Happy to start a separate discussion if folks have thoughts.

I would love to have this discussion, but would definitely prefer having it off-github(just to not spam this PR with comments). Maybe start a thread on the nixos discourse(I'm `@pyrox` on there) or ping me in the appropriate NixOS Matrix room?(I'm `@pyrox:pyrox.dev`) Would love to discuss that.
