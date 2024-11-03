From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] light: fetch source from gitlab
Date: Sun, 03 Nov 2024 09:05:04 +0000
Message-ID: <344563.c2453335685@nixpkgs.nixlore.dev>
In-Reply-To: <344563@nixpkgs.nixlore.dev>
References: <344563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344563#issuecomment-2453335685
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! For next time I'd encourage keeping the by-name move as a separate commit.

It's not an officially mandated policy, more of an opinionated one, since at least in my opinion it makes it easier to revert a bad package without subsequently needing to shift it back around the tree, as this can be more error prone and is overall counterproductive to _wanting_ packages in by-name eventually.
