From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdrop: 0.4.4 -> 0.5.0
Date: Sun, 03 Mar 2024 11:48:53 +0000
Message-ID: <292824.c1975133658@nixpkgs.nixlore.dev>
In-Reply-To: <292824@nixpkgs.nixlore.dev>
References: <292824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292824#issuecomment-1975133658
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh if it's not in 23.11 at all you'll find that the auto-backport of this PR will fail (as the package's initial addition and all prior bumps will be missing) - so you'd have to put a PR together manually using `git cherry-pick -xe ...` of all these commits.

Ok, then i'll remove it, thanks.
