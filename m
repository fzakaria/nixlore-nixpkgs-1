From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 17:32:08 +0000
Message-ID: <412068.rc2116312456@nixpkgs.nixlore.dev>
In-Reply-To: <412068@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116312456
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml

Maybe this file needs some additional context, such as a comment explaining why it exists?

> The `check-cherry-picks` workflow creates review comments that should sometimes be manually dismissed.
> When a Ci-generated review is dismissed, this workflow automatically minimizes it, to prevent it from cluttering the PR.
