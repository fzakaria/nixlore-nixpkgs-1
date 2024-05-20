From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flarum: init at 1.8.1, module
Date: Mon, 20 May 2024 07:38:03 +0000
Message-ID: <311608.c2119856924@nixpkgs.nixlore.dev>
In-Reply-To: <311608@nixpkgs.nixlore.dev>
References: <311608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311608#issuecomment-2119856924
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol thanks for linking the PRs to the ngipkgs repo. IIRC your recent comments in #foundation seemed to indicate you felt there were code quality issues with the flarum packaging work, so I was hoping you'd provide some more commentary on this upstreaming PR for our education

Hello,

My main concern has been addressed already, but I'd like to reiterate it here. I don't see the value in merging stuff into a repository outside `nixpkgs`. Even if this is enforced by the NGI contractual agreement, it seems counterproductive. NGI should either ensure that once a PR is merged into their repository, it gets upstreamed into `nixpkgs`, or they should discontinue `ngi-nix/ngipkgs` and instead support users in contributing directly to `nixpkgs`, which maintains higher quality standards.

I refrained from interfering with this PR, even though I could have requested some changes. I didn't want to block the merge over the use of a top-level `with lib;`. While technically valid, this practice is no longer recommended.

I hope my message is clear. My goal is to consolidate nix recipes in their appropriate place and avoid fragmentation. Teaching contributors to work directly with `nixpkgs` is much more valuable than contributing to a standalone repository. It's important to learn technical skills, best practices, and the social interactions on GitHub.
