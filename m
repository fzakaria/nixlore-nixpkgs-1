From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.52.1 -> 2.53.2, terragrunt: 0.75.10 -> 0.76.1
Date: Tue, 18 Mar 2025 16:31:28 +0000
Message-ID: <389836.c2733930481@nixpkgs.nixlore.dev>
In-Reply-To: <389836@nixpkgs.nixlore.dev>
References: <389836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389836#issuecomment-2733930481
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The objections to unpinning have already been raised.

I'll rehash the reasoning again, pulling from an existing PR with it pinned, identifying the package as being version sensitive, being exactly the same.

#390700 has been merged and now this PR needs rebasing

IMO we should be able to get build fixing PRs into unstable in less than 4 days, let alone master
