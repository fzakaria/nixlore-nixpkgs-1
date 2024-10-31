From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: 2.4.5 -> 2.4.7
Date: Thu, 31 Oct 2024 10:04:42 +0000
Message-ID: <352434.r2407544906@nixpkgs.nixlore.dev>
In-Reply-To: <352434@nixpkgs.nixlore.dev>
References: <352434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352434#pullrequestreview-2407544906
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for updating this PR, @itepastra. With the latest changes gnupg 2.4.6 builds and runs well on `aarch64-darwin` 👍 

❗ Given that gnupg is such an essential packages and therefore triggers many rebuilds (see labels) please change this PRs merge base to staging (for details see ["Rebasing between branches (i.e. from master to staging)" in CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging)).

Unfortunately properly testing the entirety of this PR using [nixpkgs-review](https://github.com/Mic92/nixpkgs-review) puts too much of a strain on my machine.
