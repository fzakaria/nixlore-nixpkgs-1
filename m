From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHAs sometimes fail to fetch the repo
Date: Sat, 30 Nov 2024 01:25:09 +0000
Message-ID: <360271.c2508774514@nixpkgs.nixlore.dev>
In-Reply-To: <360271@nixpkgs.nixlore.dev>
References: <360271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360271#issuecomment-2508774514
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed this is a problem. I [recently](https://github.com/NixOS/nixpkgs/pull/347786) introduced the [`get-merge-commit.sh`](https://github.com/NixOS/nixpkgs/tree/master/ci#get-merge-commitsh-github_repo-pr_number), which fixes this problem and is already used for some workflows. It still needs to get applied to them all though (or rather, the ones using `pull_request_target` and `refs/pull/.../merge`)
