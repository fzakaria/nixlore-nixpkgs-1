From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: run JS test suite as part of the checks
Date: Thu, 23 May 2024 15:13:05 +0000
Message-ID: <313982.c2127392487@nixpkgs.nixlore.dev>
In-Reply-To: <313982@nixpkgs.nixlore.dev>
References: <313982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313982#issuecomment-2127392487
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff looks good, but this should go to `staging` rather than straight to master since it causes a lot of rebuilds. See the [contributing docs section](https://github.com/NixOS/nixpkgs/blob/ac5cb0b650c56e0ca4e7427d5db221c11bd7190c/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) for how (just changing the target branch will notify a bunch of unrelated people due to github weirdness).

The commit metadata also seems wrong, check your Git `user.name` and `user.email` and use `git commit --amend --reset-author` to fix that.
