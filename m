From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fontbakery: fix build failures
Date: Mon, 01 Apr 2024 02:42:11 +0000
Message-ID: <300400.c2029062699@nixpkgs.nixlore.dev>
In-Reply-To: <300400@nixpkgs.nixlore.dev>
References: <300400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300400#issuecomment-2029062699
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. I've amended this PR to use `pyproject = true;` and the PEP-517 attributes for all four packages touched in the PR. I've also explicitly disabled tests for the gfsubsets package (there are indeed no unit tests) and added an import check, which helped me to find an undeclared dependency.
