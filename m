From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: bump elisp packages
Date: Sat, 31 May 2025 05:44:57 +0000
Message-ID: <412569.c2924385250@nixpkgs.nixlore.dev>
In-Reply-To: <412569@nixpkgs.nixlore.dev>
References: <412569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412569#issuecomment-2924385250
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The only differences are newer versions
> 
> * List the new packages
> 
> * List the dropped packages

Could you elaborate why these are useful to know?  I ask this because we will bump anyway regardless of added/dropped/bumped elisp packages.

---

I personally think two meaningful things to know are as follows.

1. The diff can be reproduced by other people to verify that the PR author does not change anything after running `update-from-overlay` script.
2. The new build failures and their fixes, upstream reports and so on.

I have a tool called [hydra-scraper](https://github.com/jian-lin/hydra-scraper) to generate PR descriptions providing these two kinds of things.
