From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 5.28.1 -> 5.35.0
Date: Sun, 25 May 2025 01:56:53 +0000
Message-ID: <410675.r2866702553@nixpkgs.nixlore.dev>
In-Reply-To: <410675@nixpkgs.nixlore.dev>
References: <410675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410675#pullrequestreview-2866702553
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for opening this PR!
I have not updated this package because last time I tried I encountered some error. Looks like it is all good now.

The PR's changes themselves are looking good, though there is some cleanup still to be done, see below.

Other than that, you should follow the commit conventions.
See: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

In short, there should only be one commit per logical unit.
So in this case, 1 commit because you touched one package.
And the commit message should be `gcs: 5.28.1 -> 5.35.0`
(Also, the PR title is missing the `:`)

If you need help squashing/rebasing, see the link above. I can also help with it if you get stuck.
