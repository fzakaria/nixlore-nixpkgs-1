From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Fri, 03 Jan 2025 03:45:05 +0000
Message-ID: <368234.c2568657667@nixpkgs.nixlore.dev>
In-Reply-To: <368234@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#issuecomment-2568657667
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to ask if you don't mind to revert formatting changes. It makes the PR quite hard to read actually.

I thought that nixpkgs was moving towards enforcing standard formatting for all nix code, so I've been doing that in all my recent PRs.

However, I see that the recent #366941, which also touched these files, did not encounter any complaints (either from automated formatting checks or from human reviewers), so I must have misunderstood where we are in that process.

In any event, since the code change is built on top of the reformatting, it's non-trivial to rebase it & get rid of the formatting.  So hopefully you can review the substantive change by just looking at this PR's second commit in isolation?
