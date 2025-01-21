From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Tue, 21 Jan 2025 09:52:44 +0000
Message-ID: <374977.c2604207416@nixpkgs.nixlore.dev>
In-Reply-To: <374977@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#issuecomment-2604207416
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for so many changes. All these is need for litestar. I don't think it should be splited into more PRs.


I think it should. Next time you're in this situation, you should open one merge request for each one of dependencies, andopen a draft PR for the package you're really interested in mentioning those as dependencies. It may seem a hassle for now, but believe me, you'll gain *tons* of time (and we will as well) in the long run:

- one good change won't be blocked by those which are starting debates
- nixpkgs-review will be faster
- you'll get *less* reviewers by PR (only maintainers of said package), so less reviews, less comments, faster iteration and -  - and it'll be easier to track for everybody

So everybody go faster, contributors and reviewers.
