From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] qq: add update-date to version
Date: Fri, 06 Sep 2024 09:54:12 +0000
Message-ID: <339343.c2333698978@nixpkgs.nixlore.dev>
In-Reply-To: <339343@nixpkgs.nixlore.dev>
References: <339343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339343#issuecomment-2333698978
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, @r-ryantm does not create PRs bumping packages in the stable release, right?  Even though it [can] be backported, I do not see why we should backport this.

EDIT: What I said above is only about adding update-date to version.

[can]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases
