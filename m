From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] update jetbrains toolbox to latest version
Date: Wed, 03 Jul 2024 19:22:02 +0000
Message-ID: <324337.c2207027970@nixpkgs.nixlore.dev>
In-Reply-To: <324337@nixpkgs.nixlore.dev>
References: <324337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324337#issuecomment-2207027970
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, divide one operation into two commit is not recommanded, you should use git rebase to squash it into one.

And Change the title of this PR and the commit message into a canonical naming, which should be `jetbrains-toolbox: 2.3.2.31487 -> 2.4.0.32175`

And I saw a kind of flags of first-time contribution, you should consider to add youself as maintainer (following the guideline in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).) and the operation you add yourself as a kind of maintainers should be split into a single commit.
