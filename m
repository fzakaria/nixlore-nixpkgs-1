From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sun, 10 Dec 2023 17:05:50 +0000
Message-ID: <273220.r1774067100@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#pullrequestreview-1774067100
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There is some confusion because the definition and role of the maintainer aren't clearly defined (and evolving over time). But in reality, until we stop using GitHub for PRs and issues, if you want to be a maintainer, you need a GitHub account to interact with the other contributors. This is already the case today, and this PR is merely recording that reality.

At the same time, I am also in favour of finding a better place to handle our PRs, and providing bridges for external contributors in the meantime. This can happen, but it should be done in parallel. Until then, I don't think we should block this PR.

Reviewed-by: zimbatm <zimbatm@users.noreply.github.com>
