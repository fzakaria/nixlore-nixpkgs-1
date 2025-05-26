From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc: mention adding maintainers must be done in a separate commit
Date: Mon, 26 May 2025 12:03:31 +0000
Message-ID: <410292.c2909499117@nixpkgs.nixlore.dev>
In-Reply-To: <410292@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292#issuecomment-2909499117
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> github has a squash+merge option right? i cant squash from github.dev and the repo is really heavy to clone just for a docs update '^^

The overwhelming majority of PRs are merged as a "normal" merge commit, not a squash-merge.

Not sure if it is spelled out anywhere explicitly, but there is an expectation that one's commit history would be readable and more-or-less atomic and reviewable for easier bisections given this workflow.
