From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavebox: 10.137.9-2 -> 10.137.11-2
Date: Tue, 24 Jun 2025 08:14:34 +0000
Message-ID: <417496.c2999288283@nixpkgs.nixlore.dev>
In-Reply-To: <417496@nixpkgs.nixlore.dev>
References: <417496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417496#issuecomment-2999288283
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this browser also doesn't fulfill requirements for packaging in Nixpkgs, esp that it has a committer as maintainer:

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.
> \- https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package

We don't consider merging r-ryantm bot PRs fast enough here. Be prepared that this browser will get removed in the future when no committer wants to maintain this.
