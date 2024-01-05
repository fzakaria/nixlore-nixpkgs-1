From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: add `zerocallusedregs` hardening flag, add `pkgsExtraHardening` package set
Date: Fri, 05 Jan 2024 22:08:21 +0000
Message-ID: <274089.c1879312974@nixpkgs.nixlore.dev>
In-Reply-To: <274089@nixpkgs.nixlore.dev>
References: <274089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274089#issuecomment-1879312974
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned on matrix: ofborg is failing because:

> This SHA and context has reached the maximum number of statuses.

~~If you force-push a new git sha, it'll start working again. Unfortunately, this is a GitHub limitation (maybe something happened during an outage that caused this), so that's the only workaround I can think of (aside from submitting a brand new PR altogether, which seems less ideal if a force-push would work).~~

It seems like the only way to get around this is to open a new PR that isn't burdened by the hundreds of commit statuses that GitHub's API takes issue with :/
