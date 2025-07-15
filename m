From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimapnotify: 2.5.2 -> 2.5.3
Date: Tue, 15 Jul 2025 17:13:04 +0000
Message-ID: <425472.c3074485388@nixpkgs.nixlore.dev>
In-Reply-To: <425472@nixpkgs.nixlore.dev>
References: <425472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425472#issuecomment-3074485388
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is already at version `2.5.2` on `unstable` and `master`. Thus, the PR name and commit message should be both changed to `goimapnotify: 2.5.2 -> 2.5.3`.

I believe #425339 is asking for the package to be updated on the stable (25.05) branch. So, you need to fix this PR first and add a backport tag, so that when this gets merged a backport PR to stable is created.
