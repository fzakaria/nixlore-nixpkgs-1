From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fctix5 packages and module update
Date: Wed, 18 Jun 2025 12:46:10 +0000
Message-ID: <417815.c2984055571@nixpkgs.nixlore.dev>
In-Reply-To: <417815@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815#issuecomment-2984055571
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re-triggering CI, because it hit the transition in #415006 on the spot.

Looks like the failing checks may not disappear, as the new checks have a different name and don't _replace_ them in the status checks list.

One option is to `git commit --amend --allow-empty --no-edit` to re-create the last commit with no changes (other than commit date and potentially committer name/email). This can then be force-pushed to get a fresh CI run.

Since it would be a different commit, the prior status checks would not be shown.
